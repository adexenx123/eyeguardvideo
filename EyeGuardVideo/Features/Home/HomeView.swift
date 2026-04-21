import SwiftUI

/// 首頁畫面
/// 白話文：打開 App 看到的第一個畫面。
///        上面有大大的 YouTube 和 YouTube Kids 卡片，小孩點了就能看影片。
///        右上角有個齒輪按鈕，家長輸入密碼才能進去改設定。
///        底部顯示目前的安全距離設定。
struct HomeView: View {
  @Environment(AppRouter.self) private var router
  @Environment(SettingsViewModel.self) private var settings
  @State private var showParentalLock = false

  private let columns = [
    GridItem(.flexible(), spacing: 16),
    GridItem(.flexible(), spacing: 16),
  ]

  var body: some View {
    ScrollView {
      VStack(spacing: 24) {
        // 說明文字
        Text("選一個影片 App 開始看吧！")
          .font(.title3)
          .foregroundStyle(.secondary)

        // 影音 App 卡片網格
        LazyVGrid(columns: columns, spacing: 16) {
          ForEach(settings.videoApps.filter { app in
            // 白話文：顯示的應用必須滿足：
            // 1. isEnabled 為 true（應用本身啟用）
            // 2. 如果是抖音，還要檢查 douyinEnabled 設定
            guard app.isEnabled else { return false }
            if app.name == "抖音" {
              return settings.douyinEnabled
            }
            return true
          }) { app in
            VideoAppCardView(app: app) {
              router.openPlayer(for: app)
            }
          }
        }
        .padding(.horizontal)

        Divider()
          .padding(.horizontal)

        // 目前設定資訊
        VStack(spacing: 8) {
          Label(
            "安全距離：\(Int(settings.safeDistanceCm)) cm",
            systemImage: "ruler"
          )
          .font(.subheadline)
          .foregroundStyle(.secondary)

          Label(
            "偵測方式：\(settings.detectionMethodName)",
            systemImage: "camera.fill"
          )
          .font(.subheadline)
          .foregroundStyle(.secondary)
        }
        .padding(.bottom, 32)
      }
      .padding(.top, 16)
    }
    .navigationTitle("護眼影音")
    .toolbar {
      ToolbarItem(placement: .topBarTrailing) {
        Button {
          showParentalLock = true
        } label: {
          Image(systemName: "gearshape.fill")
            .font(.title3)
        }
      }
    }
    .sheet(isPresented: $showParentalLock) {
      ParentalLockView {
        showParentalLock = false
        router.openSettings()
      }
    }
  }
}
