import ARKit
import Foundation

/// 用 ARKit TrueDepth 前鏡頭偵測臉部距離
/// 白話文：利用 Face ID 那顆特殊鏡頭（TrueDepth），可以精準量出你的臉離手機多遠
///        這個方法最準確（誤差只有 2 公分），但只有支援 Face ID 的裝置才能用
final class ARKitFaceDistanceService: NSObject, FaceDistanceProviding, @unchecked Sendable {
  private let session = ARSession()
  private var continuation: AsyncStream<DistanceReading>.Continuation?
  var distanceStream: AsyncStream<DistanceReading>
  private let safeDistance: Double
  private let minimumEmitInterval: TimeInterval = 0.1 // 每秒最多送 10 次

  var isAvailable: Bool {
    ARFaceTrackingConfiguration.isSupported
  }

  init(safeDistance: Double) {
    self.safeDistance = safeDistance
    // 建立初始的 AsyncStream
    var captured: AsyncStream<DistanceReading>.Continuation?
    self.distanceStream = AsyncStream { captured = $0 }
    self.continuation = captured
    super.init()
    session.delegate = self
  }

  /// 重建 AsyncStream（每次 start() 時都建立新的）
  private func recreateStream() {
    var captured: AsyncStream<DistanceReading>.Continuation?
    self.distanceStream = AsyncStream { captured = $0 }
    self.continuation = captured
    print("🔄 已重建 AsyncStream")
  }

  func start() {
    print("🎬 ARKitFaceDistanceService.start()")
    guard isAvailable else {
      print("❌ ARKit 不支援此裝置")
      return
    }
    // 每次啟動前，先重建 AsyncStream，確保是新鮮的
    recreateStream()
    let config = ARFaceTrackingConfiguration()
    config.isLightEstimationEnabled = false
    session.run(config, options: [])
    print("✅ ARSession 已啟動")
  }

  func stop() {
    print("⏸️ ARKitFaceDistanceService.stop()")
    session.pause()
    print("✅ ARSession 已暫停")
    // 完成舊的 AsyncStream，這樣新的 observationTask 才不會卡在舊 stream
    continuation?.finish()
    print("🏁 已完成舊的 AsyncStream")
  }
}

extension ARKitFaceDistanceService: ARSessionDelegate {
  /// ARKit 每偵測到臉部更新就會呼叫這裡
  /// 白話文：每次鏡頭看到你的臉，就會跑到這裡，
  ///        我們從中取出「你的臉離鏡頭多遠」這個資訊
  func session(_ session: ARSession, didUpdate anchors: [ARAnchor]) {
    guard let faceAnchor = anchors.compactMap({ $0 as? ARFaceAnchor }).first else {
      return
    }

    // ARKit 的座標系：鏡頭在原點，臉在前方，Z 軸是負數
    // 所以要取負值才是正的距離
    let distanceMeters = Double(-faceAnchor.transform.columns.3.z)

    // 驗證距離是否合理（防止座標系初始化時出現負數）
    // 白話文：如果距離是負數或太小（< 0.05 公尺 = 5 公分），
    //        說明座標系還沒初始化好，忽略這次數據
    guard distanceMeters > 0.05 else {
      print("⚠️ ARKit 座標系未初始化，距離無效: \(distanceMeters) m，忽略")
      return
    }

    let reading = DistanceReading(
      meters: distanceMeters,
      zone: ViewingZone(distance: distanceMeters, safeThreshold: safeDistance),
      timestamp: .now
    )
    print("📤 ARKit 產生距離資料: \(String(format: "%.2f", distanceMeters)) m")
    continuation?.yield(reading)
  }
}
