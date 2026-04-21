import Foundation

/// 所有頁面的路由定義
/// 白話文：App 裡有哪些頁面可以去，像是看影片的頁面和設定頁面
enum Destination: Hashable {
  case player(VideoApp)
  case settings
}
