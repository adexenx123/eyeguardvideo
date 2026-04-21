import SwiftUI
import UIKit

/// 模糊效果的覆蓋層
/// 白話文：這是一層「毛玻璃」效果，蓋在影片上面。
///        當小孩靠太近時，這層毛玻璃就會變得越來越明顯，
///        讓影片看起來模模糊糊的，逼他們退後才能看清楚。
struct BlurOverlayView: UIViewRepresentable {
  let manager: BlurOverlayManager

  func makeUIView(context: Context) -> UIVisualEffectView {
    let blurEffect = UIBlurEffect(style: .dark)
    let view = UIVisualEffectView(effect: blurEffect)
    // 一開始完全透明（看不到模糊效果）
    view.alpha = 0
    // 告訴 manager 要控制這個 view
    manager.attach(to: view)
    return view
  }

  func updateUIView(_ uiView: UIVisualEffectView, context: Context) {
    // manager 會直接控制 alpha，這裡不需要做任何事
  }
}
