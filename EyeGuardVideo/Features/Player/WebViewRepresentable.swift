import SwiftUI
import WebKit

/// 把 WKWebView 包裝成 SwiftUI 可以用的元件
/// 白話文：SwiftUI 原生沒有網頁瀏覽器，所以我們把 UIKit 的 WKWebView
///        包起來，讓它可以在 SwiftUI 裡面使用。
///        這個元件負責載入 YouTube 等網站的手機版網頁，並支援快取。
struct WebViewRepresentable: UIViewRepresentable {
  let url: URL
  let refreshTrigger: UUID  // 用來觸發刷新（每次值變化就重新加載）
  let goBackTrigger: UUID  // 用來觸發網頁返回
  let goForwardTrigger: UUID  // 用來觸發網頁前進

  class Coordinator {
    var lastRefreshTrigger: UUID?
    var lastGoBackTrigger: UUID?
    var lastGoForwardTrigger: UUID?
    weak var webView: WKWebView?
  }

  func makeCoordinator() -> Coordinator {
    Coordinator()
  }

  func makeUIView(context: Context) -> WKWebView {
    let config = WKWebViewConfiguration()

    // 允許影片在頁面內播放（不強制全螢幕）
    config.allowsInlineMediaPlayback = true
    // 不需要使用者點擊就能播放影片
    config.mediaTypesRequiringUserActionForPlayback = []

    // 啟用持久化快取（第二次載入更快）
    // 白話文：把網頁存起來，下次打開時不用重新下載
    config.websiteDataStore = WKWebsiteDataStore.default()

    let webView = WKWebView(frame: .zero, configuration: config)
    webView.scrollView.bounces = false
    webView.isOpaque = false // 讓背景透明，加快初次渲染

    // 設定 User-Agent 讓 YouTube 顯示手機版網頁
    webView.customUserAgent =
      "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Mobile/15E148 Safari/604.1"

    // 直接載入（現在有快取會更快）
    var request = URLRequest(url: url)
    request.cachePolicy = .returnCacheDataElseLoad // 優先用快取
    request.timeoutInterval = 10
    webView.load(request)

    print("📄 開始載入: \(url.host ?? "未知網址")")

    // 保存 webView 到 Coordinator，讓返回按鈕可以使用它
    context.coordinator.webView = webView

    return webView
  }

  func updateUIView(_ webView: WKWebView, context: Context) {
    // URL 改變時重新載入
    if webView.url != url {
      var request = URLRequest(url: url)
      request.cachePolicy = .returnCacheDataElseLoad
      request.timeoutInterval = 10
      webView.load(request)
      print("📄 重新載入: \(url.host ?? "未知網址")")
    }

    // refreshTrigger 變化時也重新載入（手動刷新）
    // 白話文：refreshTrigger 每次變化就代表用戶按了刷新按鈕
    // 我們就重新載入頁面
    if context.coordinator.lastRefreshTrigger != refreshTrigger {
      var request = URLRequest(url: url)
      request.cachePolicy = .returnCacheDataElseLoad
      request.timeoutInterval = 10
      webView.load(request)
      print("🔄 用戶按了刷新，重新載入: \(url.host ?? "未知網址")")
      context.coordinator.lastRefreshTrigger = refreshTrigger
    }

    // goBackTrigger 變化時執行網頁返回
    // 白話文：goBackTrigger 每次變化就代表用戶按了返回按鈕
    // 我們就執行 JavaScript 的 history.back() 返回上一頁
    if context.coordinator.lastGoBackTrigger != goBackTrigger {
      webView.evaluateJavaScript("window.history.back()") { _, error in
        if let error = error {
          print("⚠️ 網頁返回失敗: \(error.localizedDescription)")
        } else {
          print("⬅️ 已執行網頁返回")
        }
      }
      context.coordinator.lastGoBackTrigger = goBackTrigger
    }

    // goForwardTrigger 變化時執行網頁前進
    // 白話文：goForwardTrigger 每次變化就代表用戶向左滑動
    // 我們就執行 JavaScript 的 history.forward() 前進到下一頁
    if context.coordinator.lastGoForwardTrigger != goForwardTrigger {
      webView.evaluateJavaScript("window.history.forward()") { _, error in
        if let error = error {
          print("⚠️ 網頁前進失敗: \(error.localizedDescription)")
        } else {
          print("➡️ 已執行網頁前進")
        }
      }
      context.coordinator.lastGoForwardTrigger = goForwardTrigger
    }
  }
}
