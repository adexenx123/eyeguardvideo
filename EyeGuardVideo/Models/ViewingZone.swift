import SwiftUI

/// 觀看距離的三個區域
/// 白話文：就像紅綠燈一樣，綠色=安全、黃色=注意、紅色=危險
enum ViewingZone: Sendable {
  case safe
  case warning
  case danger

  /// 根據實際距離和安全閾值，判斷在哪個區域
  /// 白話文：量你離螢幕多遠，然後告訴你是安全還是危險
  /// - 超過安全距離 → 安全（綠色）
  /// - 在安全距離和危險距離之間 → 注意（黃色）
  /// - 小於危險距離 → 危險（紅色）
  init(distance: Double, safeThreshold: Double) {
    let dangerThreshold = safeThreshold - 0.15
    if distance >= safeThreshold {
      self = .safe
    } else if distance >= dangerThreshold {
      self = .warning
    } else {
      self = .danger
    }
  }

  var tintColor: Color {
    switch self {
    case .safe: .green
    case .warning: .yellow
    case .danger: .red
    }
  }

  var label: String {
    switch self {
    case .safe: "安全"
    case .warning: "注意"
    case .danger: "太近了！"
    }
  }

  var iconName: String {
    switch self {
    case .safe: "face.smiling"
    case .warning: "exclamationmark.triangle"
    case .danger: "eye.slash"
    }
  }
}
