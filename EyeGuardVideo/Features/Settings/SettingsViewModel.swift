import ARKit
import Foundation

/// 設定頁面的邏輯控制器
/// 白話文：管理所有 App 設定的「大腦」，包含：
///        - 安全距離（離螢幕多遠才算安全）
///        - 家長密碼（防止小孩亂改設定）
///        - 影音平台清單（哪些平台可以用）
@Observable
@MainActor
final class SettingsViewModel {
  /// 安全距離（公尺）
  var safeDistanceMeters: Double {
    didSet { UserDefaults.standard.set(safeDistanceMeters, forKey: "safeDistance") }
  }

  /// 安全距離（公分，方便 UI 顯示）
  var safeDistanceCm: Double {
    get { safeDistanceMeters * 100 }
    set { safeDistanceMeters = newValue / 100 }
  }

  /// 家長密碼
  var parentalPasscode: String {
    get { KeychainHelper.load(key: "parentalPasscode") ?? "" }
    set { KeychainHelper.save(key: "parentalPasscode", value: newValue) }
  }

  /// 是否已設定過密碼
  var hasPasscode: Bool {
    !parentalPasscode.isEmpty
  }

  /// 影音平台清單
  var videoApps: [VideoApp] = []

  /// 偵測方式名稱
  var detectionMethodName: String {
    ARFaceTrackingConfiguration.isSupported ? "ARKit（精準模式）" : "Vision（相容模式）"
  }

  /// 抖音是否啟用
  /// 白話文：家長可以在設定頁關閉抖音，小孩就看不到抖音選項
  var douyinEnabled: Bool {
    didSet { UserDefaults.standard.set(douyinEnabled, forKey: "douyinEnabled") }
  }

  init() {
    let saved = UserDefaults.standard.double(forKey: "safeDistance")
    self.safeDistanceMeters = saved > 0 ? saved : 0.40 // 預設 40 公分
    // 預設啟用抖音，除非家長之前關閉過
    self.douyinEnabled = UserDefaults.standard.object(forKey: "douyinEnabled") as? Bool ?? true
    loadVideoApps()
  }

  /// 從 bundled JSON 載入影音平台清單
  private func loadVideoApps() {
    guard let url = Bundle.main.url(forResource: "VideoApps", withExtension: "json"),
      let data = try? Data(contentsOf: url),
      let apps = try? JSONDecoder().decode([VideoApp].self, from: data)
    else {
      // JSON 讀取失敗就用硬編碼的預設值
      videoApps = Self.defaultApps
      return
    }
    videoApps = apps
  }

  private static let defaultApps: [VideoApp] = [
    VideoApp(
      id: UUID(uuidString: "A1B2C3D4-E5F6-7890-ABCD-EF1234567890")!,
      name: "YouTube",
      urlString: "https://m.youtube.com",
      iconName: "play.rectangle.fill",
      isEnabled: true
    ),
    VideoApp(
      id: UUID(uuidString: "B2C3D4E5-F6A7-8901-BCDE-F12345678901")!,
      name: "YouTube Kids",
      urlString: "https://www.youtubekids.com",
      iconName: "figure.and.child.holdinghands",
      isEnabled: true
    ),
  ]
}

// MARK: - Keychain 存取工具
/// 白話文：把密碼存在 Keychain（iPhone 的密碼保險箱）裡，
///        比存在 UserDefaults 安全很多，別人很難偷看到。

enum KeychainHelper {
  static func save(key: String, value: String) {
    let data = Data(value.utf8)
    let query: [String: Any] = [
      kSecClass as String: kSecClassGenericPassword,
      kSecAttrAccount as String: key,
    ]
    SecItemDelete(query as CFDictionary)

    let addQuery: [String: Any] = [
      kSecClass as String: kSecClassGenericPassword,
      kSecAttrAccount as String: key,
      kSecValueData as String: data,
    ]
    SecItemAdd(addQuery as CFDictionary, nil)
  }

  static func load(key: String) -> String? {
    let query: [String: Any] = [
      kSecClass as String: kSecClassGenericPassword,
      kSecAttrAccount as String: key,
      kSecReturnData as String: true,
      kSecMatchLimit as String: kSecMatchLimitOne,
    ]
    var result: AnyObject?
    let status = SecItemCopyMatching(query as CFDictionary, &result)
    guard status == errSecSuccess, let data = result as? Data else { return nil }
    return String(data: data, encoding: .utf8)
  }

  static func delete(key: String) {
    let query: [String: Any] = [
      kSecClass as String: kSecClassGenericPassword,
      kSecAttrAccount as String: key,
    ]
    SecItemDelete(query as CFDictionary)
  }
}
