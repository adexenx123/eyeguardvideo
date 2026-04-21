import SwiftUI

/// 單個影音 App 的卡片
/// 白話文：首頁上每個影音平台（YouTube、YouTube Kids）的大按鈕。
///        做成大大的圓角卡片，小孩容易點擊。
///        卡片上有圖示和名稱，看起來就像手機桌面的 App 圖示。
struct VideoAppCardView: View {
  let app: VideoApp
  let action: () -> Void

  var body: some View {
    Button(action: action) {
      VStack(spacing: 16) {
        Image(systemName: app.iconName)
          .font(.system(size: 48))
          .foregroundStyle(.white)
          .frame(width: 100, height: 100)
          .background(
            gradient(for: app.name),
            in: RoundedRectangle(cornerRadius: 24)
          )
          .shadow(color: .black.opacity(0.15), radius: 8, y: 4)

        Text(app.name)
          .font(.title3.bold())
          .foregroundStyle(.primary)
      }
      .frame(maxWidth: .infinity)
      .padding(.vertical, 24)
      .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 20))
    }
    .buttonStyle(.plain)
  }

  /// 每個 App 用不同的漸層顏色
  private func gradient(for name: String) -> LinearGradient {
    switch name {
    case "YouTube":
      return LinearGradient(
        colors: [.red, .red.opacity(0.7)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
      )
    case "YouTube Kids":
      return LinearGradient(
        colors: [.orange, .pink],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
      )
    default:
      return LinearGradient(
        colors: [.blue, .purple],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
      )
    }
  }
}
