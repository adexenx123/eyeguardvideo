import SwiftUI

/// 家長密碼鎖畫面
/// 白話文：要進入設定頁之前，會先跳出這個畫面要求輸入 4 位數密碼。
///        如果是第一次使用（還沒設密碼），就讓家長設定一個新密碼。
///        這樣小孩就不能自己偷改安全距離或關掉護眼功能。
struct ParentalLockView: View {
  @Environment(SettingsViewModel.self) private var settings
  @Environment(\.dismiss) private var dismiss
  @State private var inputCode = ""
  @State private var confirmCode = ""
  @State private var isSettingNew = false
  @State private var errorMessage = ""
  @FocusState private var isFocused: Bool

  /// 密碼驗證通過後要做的事
  let onAuthenticated: () -> Void

  var body: some View {
    NavigationStack {
      VStack(spacing: 32) {
        // 圖示
        Image(systemName: "lock.shield.fill")
          .font(.system(size: 64))
          .foregroundStyle(.blue)

        // 標題
        Text(titleText)
          .font(.title2.bold())
          .multilineTextAlignment(.center)

        // 密碼輸入
        VStack(spacing: 16) {
          SecureField("輸入 4 位數密碼", text: $inputCode)
            .keyboardType(.numberPad)
            .textContentType(.oneTimeCode)
            .font(.title3)
            .multilineTextAlignment(.center)
            .focused($isFocused)
            .onChange(of: inputCode) { _, newValue in
              // 限制只能輸入 4 位數字
              inputCode = String(newValue.filter(\.isNumber).prefix(4))
            }

          if isSettingNew {
            SecureField("再輸入一次確認", text: $confirmCode)
              .keyboardType(.numberPad)
              .font(.title3)
              .multilineTextAlignment(.center)
              .onChange(of: confirmCode) { _, newValue in
                confirmCode = String(newValue.filter(\.isNumber).prefix(4))
              }
          }
        }
        .padding(.horizontal, 40)

        // 錯誤訊息
        if !errorMessage.isEmpty {
          Text(errorMessage)
            .font(.callout)
            .foregroundStyle(.red)
        }

        // 確認按鈕
        Button(action: handleSubmit) {
          Text(isSettingNew ? "設定密碼" : "解鎖")
            .font(.headline)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
        }
        .buttonStyle(.borderedProminent)
        .disabled(!isInputValid)
        .padding(.horizontal, 40)

        Spacer()
      }
      .padding(.top, 40)
      .navigationBarTitleDisplayMode(.inline)
      .toolbar {
        ToolbarItem(placement: .topBarLeading) {
          Button("取消") { dismiss() }
        }
      }
      .onAppear {
        isSettingNew = !settings.hasPasscode
        isFocused = true
      }
    }
  }

  private var titleText: String {
    isSettingNew ? "設定家長密碼" : "請輸入家長密碼"
  }

  private var isInputValid: Bool {
    if isSettingNew {
      return inputCode.count == 4 && confirmCode.count == 4
    }
    return inputCode.count == 4
  }

  private func handleSubmit() {
    errorMessage = ""

    if isSettingNew {
      guard inputCode == confirmCode else {
        errorMessage = "兩次密碼不一致，請重新輸入"
        confirmCode = ""
        return
      }
      settings.parentalPasscode = inputCode
      dismiss()
      onAuthenticated()
    } else {
      guard inputCode == settings.parentalPasscode else {
        errorMessage = "密碼錯誤"
        inputCode = ""
        return
      }
      dismiss()
      onAuthenticated()
    }
  }
}
