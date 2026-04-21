import UIKit

/// 把距離轉換成模糊強度的管理器
/// 白話文：這個東西負責「距離越近，畫面越糊」的邏輯
///        它會算出一個 0 到 1 的數字（0=完全清楚，1=完全模糊）
///        然後用動畫平滑地調整模糊程度，不會突然跳來跳去
@MainActor
final class BlurOverlayManager {
  private weak var blurView: UIVisualEffectView?
  private var animator: UIViewPropertyAnimator?
  private let safeDistance: Double
  /// 緩衝區大小：從「開始模糊」到「完全模糊」的距離範圍
  private let warningRange: Double = 0.15

  init(safeDistance: Double) {
    self.safeDistance = safeDistance
  }

  /// 綁定要控制的模糊視圖
  func attach(to view: UIVisualEffectView) {
    blurView = view
  }

  /// 根據距離讀數更新模糊程度
  /// 白話文：
  /// - 距離 >= 安全距離（例如 40cm）→ intensity = 0 → 完全清楚
  /// - 距離在 25~40cm 之間 → intensity 從 0 漸增到 1 → 越來越糊
  /// - 距離 < 25cm → intensity = 1 → 完全模糊
  /// 用平方曲線（ease-in）讓模糊感覺更自然
  func update(from reading: DistanceReading) {
    let raw = (safeDistance - reading.meters) / warningRange
    let clamped = min(max(raw, 0), 1)
    let intensity = clamped * clamped // 平方曲線，接近才會快速變糊
    animateTo(intensity: intensity)
  }

  private func animateTo(intensity: Double) {
    animator?.stopAnimation(true)

    // 白話文：如果距離已經安全（intensity = 0），直接變清晰，不用漸變
    // 但如果還在變模糊（intensity > 0），才用 0.3 秒平滑過渡
    if intensity == 0 {
      // 直接清晰，無動畫
      self.blurView?.alpha = 0
    } else {
      // 漸進模糊，有動畫
      animator = UIViewPropertyAnimator(duration: 0.3, curve: .easeInOut) { [weak self] in
        self?.blurView?.alpha = intensity
      }
      animator?.startAnimation()
    }
  }
}
