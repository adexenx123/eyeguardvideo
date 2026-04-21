import SwiftUI

/// 管理頁面切換的路由器
/// 白話文：就像 App 的導航員，負責記住你現在在哪一頁、要去哪一頁
@Observable
@MainActor
final class AppRouter {
  var path = NavigationPath()

  func openPlayer(for app: VideoApp) {
    path.append(Destination.player(app))
  }

  func openSettings() {
    path.append(Destination.settings)
  }

  func popToRoot() {
    path = NavigationPath()
  }
}
