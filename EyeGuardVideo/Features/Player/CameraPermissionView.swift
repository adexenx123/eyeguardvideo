import SwiftUI

/// 相機權限提示畫面
/// 白話文：如果使用者不允許 App 用相機，就顯示這個畫面，
///        告訴他們為什麼需要相機（偵測距離保護眼睛），
///        然後提供一個按鈕讓他們跳到系統設定去開啟權限。
struct CameraPermissionView: View {
  var body: some View {
    VStack(spacing: 24) {
      Image(systemName: "camera.fill")
        .font(.system(size: 56))
        .foregroundStyle(.blue)
        .padding(.bottom, 8)

      Text("需要相機權限")
        .font(.title2.bold())

      Text("護眼功能需要使用前鏡頭來偵測觀看距離，保護你的眼睛。請在設定中允許相機存取。")
        .font(.body)
        .multilineTextAlignment(.center)
        .foregroundStyle(.secondary)
        .padding(.horizontal)

      Button(action: openSettings) {
        Label("前往設定", systemImage: "gear")
          .font(.headline)
          .frame(maxWidth: .infinity)
          .padding(.vertical, 14)
      }
      .buttonStyle(.borderedProminent)
      .tint(.blue)
      .padding(.horizontal, 40)
    }
    .padding(32)
    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 24))
    .padding(24)
  }

  private func openSettings() {
    guard let url = URL(string: UIApplication.openSettingsURLString) else { return }
    UIApplication.shared.open(url)
  }
}

#Preview {
  ZStack {
    Color.black.ignoresSafeArea()
    CameraPermissionView()
  }
}
