import ARKit

/// 自動選擇最適合的距離偵測方案
/// 白話文：看看這台裝置有沒有 TrueDepth 鏡頭（Face ID 的那顆）
///        有的話用 ARKit（比較準），沒有的話用 Vision（普通鏡頭也能用）
enum FaceDistanceServiceFactory {
  static func makeService(safeDistance: Double) -> any FaceDistanceProviding {
    if ARFaceTrackingConfiguration.isSupported {
      return ARKitFaceDistanceService(safeDistance: safeDistance)
    } else {
      return VisionFaceDistanceService(safeDistance: safeDistance)
    }
  }
}
