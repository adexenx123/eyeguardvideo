import Foundation

/// 影音平台的資料模型
/// 白話文：每個影音 App（像 YouTube）的基本資料，包含名稱、網址、圖示
struct VideoApp: Codable, Identifiable, Hashable, Sendable {
  let id: UUID
  var name: String
  var urlString: String
  var iconName: String
  var isEnabled: Bool

  var url: URL? {
    URL(string: urlString)
  }
}
