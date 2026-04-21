import Foundation

/// 一次距離偵測的結果
/// 白話文：前鏡頭每偵測一次臉部距離，就會產生一筆這樣的資料
struct DistanceReading: Sendable {
  /// 實際距離（公尺）
  let meters: Double
  /// 屬於哪個安全區域
  let zone: ViewingZone
  /// 偵測時間
  let timestamp: Date

  /// 公分數（方便顯示）
  var centimeters: Int {
    Int(meters * 100)
  }

  /// 還沒偵測到時的預設值
  static let unknown = DistanceReading(
    meters: 1.0,
    zone: .safe,
    timestamp: .now
  )
}
