import Foundation

/// 臉部距離偵測的統一介面
/// 白話文：不管用哪種方法偵測（ARKit 或 Vision），都要提供一樣的功能
///        這樣其他程式碼不用管是用哪種偵測方式，只要讀取距離就好
protocol FaceDistanceProviding: AnyObject, Sendable {
  /// 持續產出距離讀數的資料流
  var distanceStream: AsyncStream<DistanceReading> { get }
  /// 開始偵測
  func start()
  /// 停止偵測（省電）
  func stop()
  /// 這個裝置能不能用這種偵測方式
  var isAvailable: Bool { get }
}
