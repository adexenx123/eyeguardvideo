import SwiftUI

/// App 的入口點
/// 白話文：整個 App 從這裡開始跑。
///        它會建立「總管」（AppContainer），然後顯示首頁。
///        當你點了 YouTube 或設定，就會用 NavigationStack 切換到對應的頁面。
@main
struct EyeGuardVideoApp: App {
  @State private var container = AppContainer()

  var body: some Scene {
    @Bindable var router = container.router
    WindowGroup {
      NavigationStack(path: $router.path) {
        HomeView()
          .navigationDestination(for: Destination.self) { destination in
            switch destination {
            case .player(let app):
              PlayerView(
                videoApp: app,
                safeDistance: container.settings.safeDistanceMeters
              )
            case .settings:
              SettingsView()
            }
          }
      }
      .environment(container.router)
      .environment(container.settings)
    }
  }
}
