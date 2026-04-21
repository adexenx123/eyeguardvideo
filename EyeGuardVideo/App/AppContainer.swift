import SwiftUI

/// 依賴注入容器
/// 白話文：這是整個 App 的「總管」，負責建立所有需要的服務，
///        然後把它們傳給需要的畫面。這樣所有畫面共用同一份設定資料，
///        改了設定馬上所有地方都會更新。
@Observable
@MainActor
final class AppContainer {
  let router = AppRouter()
  let settings = SettingsViewModel()
}
