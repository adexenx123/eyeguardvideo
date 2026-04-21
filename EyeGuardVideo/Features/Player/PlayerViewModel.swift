import AVFoundation
import SwiftUI

/// 播放頁面的邏輯控制器
/// 白話文：這是播放頁面的「大腦」，負責：
///        1. 啟動前鏡頭偵測臉部距離
///        2. 根據距離控制模糊效果
///        3. 管理相機權限
///        4. 在不需要時停止偵測（省電）
@Observable
@MainActor
final class PlayerViewModel {
  let videoApp: VideoApp
  private(set) var currentReading: DistanceReading = .unknown
  private(set) var cameraPermissionDenied = false
  var showDistanceIndicator = true

  let blurManager: BlurOverlayManager
  private let distanceService: any FaceDistanceProviding
  private var observationTask: Task<Void, Never>?

  init(videoApp: VideoApp, safeDistance: Double) {
    self.videoApp = videoApp
    self.blurManager = BlurOverlayManager(safeDistance: safeDistance)
    self.distanceService = FaceDistanceServiceFactory.makeService(safeDistance: safeDistance)
  }

  /// 開始偵測距離
  /// 白話文：
  /// 1. 先問使用者「可以用你的相機嗎？」
  /// 2. 如果不行 → 顯示權限提示
  /// 3. 如果可以 → 開始偵測，每次收到距離資料就更新模糊效果
  func start() async {
    print("🟢 PlayerViewModel.start() 被呼叫")
    let granted = await AVCaptureDevice.requestAccess(for: .video)
    print("📷 相機權限: \(granted)")
    guard granted else {
      cameraPermissionDenied = true
      return
    }
    cameraPermissionDenied = false

    print("🔧 呼叫 distanceService.start()")
    distanceService.start()

    observationTask = Task { [weak self] in
      guard let self else { return }
      print("👁️ observationTask 開始監聽 distanceStream")
      for await reading in self.distanceService.distanceStream {
        print("📊 收到距離讀數: \(reading.centimeters) cm, 區域: \(reading.zone.label)")
        self.currentReading = reading
        self.blurManager.update(from: reading)
      }
      print("⚠️ distanceStream 已終止")
    }
  }

  /// 停止偵測（離開播放頁或 App 進入背景時呼叫）
  func stop() {
    print("🔴 PlayerViewModel.stop() 被呼叫")
    observationTask?.cancel()
    observationTask = nil
    print("🛑 已取消 observationTask")
    distanceService.stop()
    print("🛑 已呼叫 distanceService.stop()")
  }
}
