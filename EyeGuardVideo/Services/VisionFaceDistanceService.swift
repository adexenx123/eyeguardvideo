import AVFoundation
import Foundation
import Vision

/// 用 Vision 框架偵測臉部距離（不需要 TrueDepth）
/// 白話文：用普通前鏡頭拍照，然後用 AI 找到臉在哪裡。
///        臉的框框越大 = 人越近，框框越小 = 人越遠。
///        這個方法不如 ARKit 精準（誤差大約 10 公分），但所有裝置都能用，
///        特別是沒有 Face ID 的 iPad。
final class VisionFaceDistanceService: NSObject, FaceDistanceProviding, @unchecked Sendable {
  private var captureSession: AVCaptureSession?
  private var videoOutput: AVCaptureVideoDataOutput?
  private let processingQueue = DispatchQueue(label: "face-distance-vision")
  private var continuation: AsyncStream<DistanceReading>.Continuation?
  var distanceStream: AsyncStream<DistanceReading>
  private let safeDistance: Double

  /// 已知的平均臉寬（公尺），用來估算距離
  private let knownFaceWidth: Double = 0.15
  /// 前鏡頭的大約焦距（像素），不同裝置會不同，這是合理的預設值
  private let estimatedFocalLength: Double = 600.0

  var isAvailable: Bool { true }

  init(safeDistance: Double) {
    self.safeDistance = safeDistance
    // 建立初始的 AsyncStream
    var captured: AsyncStream<DistanceReading>.Continuation?
    self.distanceStream = AsyncStream(bufferingPolicy: .bufferingNewest(1)) { captured = $0 }
    self.continuation = captured
    super.init()
  }

  /// 重建 AsyncStream（每次 start() 時都建立新的）
  private func recreateStream() {
    var captured: AsyncStream<DistanceReading>.Continuation?
    self.distanceStream = AsyncStream(bufferingPolicy: .bufferingNewest(1)) { captured = $0 }
    self.continuation = captured
    print("🔄 已重建 AsyncStream")
  }

  func start() {
    print("🎬 VisionFaceDistanceService.start()")
    // 每次啟動前，先重建 AsyncStream，確保是新鮮的
    recreateStream()

    let session = AVCaptureSession()
    session.sessionPreset = .low

    guard
      let device = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .front),
      let input = try? AVCaptureDeviceInput(device: device)
    else {
      print("❌ 無法取得前鏡頭")
      return
    }

    if session.canAddInput(input) {
      session.addInput(input)
      print("✅ 已添加相機輸入")
    }

    // 每次都建立新的 videoOutput，避免舊的 output 被綁定到舊 session
    let output = AVCaptureVideoDataOutput()
    output.setSampleBufferDelegate(self, queue: processingQueue)
    output.alwaysDiscardsLateVideoFrames = true

    if session.canAddOutput(output) {
      session.addOutput(output)
      self.videoOutput = output
      print("✅ 已添加影片輸出")
    } else {
      print("❌ 無法添加影片輸出到 session")
    }

    self.captureSession = session
    session.startRunning()
    print("✅ AVCaptureSession 已啟動")
  }

  func stop() {
    print("⏸️ VisionFaceDistanceService.stop()")
    if let session = captureSession {
      if let output = videoOutput {
        session.removeOutput(output)
        print("✅ 已移除影片輸出")
      }
      session.stopRunning()
      print("✅ AVCaptureSession 已停止")
    }
    captureSession = nil
    videoOutput = nil
    // 完成舊的 AsyncStream，這樣新的 observationTask 才不會卡在舊 stream
    continuation?.finish()
    print("🏁 已完成舊的 AsyncStream")
  }
}

extension VisionFaceDistanceService: AVCaptureVideoDataOutputSampleBufferDelegate {
  /// 每一幀畫面都會呼叫這裡
  /// 白話文：鏡頭每拍一張照片，就送到這裡來找臉
  func captureOutput(
    _ output: AVCaptureOutput,
    didOutput sampleBuffer: CMSampleBuffer,
    from connection: AVCaptureConnection
  ) {
    guard let pixelBuffer = CMSampleBufferGetImageBuffer(sampleBuffer) else { return }

    let imageWidth = Double(CVPixelBufferGetWidth(pixelBuffer))

    let request = VNDetectFaceRectanglesRequest { [weak self] request, _ in
      guard let self,
        let results = request.results as? [VNFaceObservation],
        let face = results.first
      else { return }

      // Vision 回傳的 boundingBox 是 0~1 的比例值
      // 乘以圖片寬度就得到臉在畫面中佔多少像素
      let facePixelWidth = face.boundingBox.width * imageWidth

      // 距離估算公式：距離 = (焦距 × 真實臉寬) / 臉在畫面中的像素寬度
      // 白話文：臉在畫面中看起來越大，代表人越近
      let estimatedDistance = (self.estimatedFocalLength * self.knownFaceWidth) / facePixelWidth

      // 驗證距離是否合理（防止異常數據）
      // 白話文：如果距離異常（太小或太大），忽略這次數據
      guard estimatedDistance > 0.05 && estimatedDistance < 5.0 else {
        print("⚠️ Vision 距離異常，忽略: \(estimatedDistance) m")
        return
      }

      let reading = DistanceReading(
        meters: estimatedDistance,
        zone: ViewingZone(distance: estimatedDistance, safeThreshold: self.safeDistance),
        timestamp: .now
      )
      print("📤 Vision 產生距離資料: \(String(format: "%.2f", estimatedDistance)) m")
      self.continuation?.yield(reading)
    }

    let handler = VNImageRequestHandler(cvPixelBuffer: pixelBuffer, options: [:])
    try? handler.perform([request])
  }
}
