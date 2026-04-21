import SwiftUI
import ARKit

/// 設定頁面
/// 白話文：家長才能進來的設定頁面，可以調整：
///        - 安全距離（滑桿，20~60 公分）
///        - 修改家長密碼
///        - 查看偵測方式（ARKit 或 Vision）
struct SettingsView: View {
  @Environment(SettingsViewModel.self) private var settings
  @State private var showChangePasscode = false

  var body: some View {
    @Bindable var bindSettings = settings

    List {
      // 安全距離設定
      Section {
        VStack(alignment: .leading, spacing: 12) {
          HStack {
            Text("安全距離")
              .font(.headline)
            Spacer()
            Text("\(Int(bindSettings.safeDistanceCm)) cm")
              .font(.title3.bold())
              .monospacedDigit()
              .foregroundStyle(.blue)
          }

          Slider(value: $bindSettings.safeDistanceCm, in: 20...60, step: 1)
            .tint(.blue)

          Text("建議 30~50 公分，距離太近會傷眼睛")
            .font(.caption)
            .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
      } header: {
        Label("觀看距離", systemImage: "ruler")
      }

      // 偵測方式
      Section {
        HStack {
          Text("偵測方式")
          Spacer()
          Text(bindSettings.detectionMethodName)
            .foregroundStyle(.secondary)
        }

        HStack {
          Text("說明")
          Spacer()
          Text(detectionDescription)
            .font(.caption)
            .foregroundStyle(.secondary)
            .multilineTextAlignment(.trailing)
        }
      } header: {
        Label("距離偵測", systemImage: "camera.fill")
      }

      // 家長密碼
      Section {
        Button("修改家長密碼") {
          showChangePasscode = true
        }

        Button("清除密碼", role: .destructive) {
          bindSettings.parentalPasscode = ""
        }
      } header: {
        Label("安全設定", systemImage: "lock.shield")
      }

      // 內容管理
      Section {
        Toggle("啟用抖音", isOn: $bindSettings.douyinEnabled)
          .tint(.blue)
      } header: {
        Label("應用管理", systemImage: "apps.iphone")
      } footer: {
        Text("關閉後，首頁將不顯示抖音選項")
          .font(.caption)
          .foregroundStyle(.secondary)
      }

      // 關於
      Section {
        VStack(alignment: .leading, spacing: 8) {
          Text("護眼影音")
            .font(.headline)
          Text("保護孩子的視力，讓他們養成健康的觀看習慣。")
            .font(.caption)
            .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
      } header: {
        Label("關於", systemImage: "info.circle")
      }
    }
    .navigationTitle("設定")
    .navigationBarTitleDisplayMode(.inline)
    .sheet(isPresented: $showChangePasscode) {
      ChangePasscodeView()
    }
  }

  private var detectionDescription: String {
    // 因為我們在 body 中宣告了 bindSettings，無法在此直接訪問
    // 改成檢查 ARFaceTrackingConfiguration.isSupported
    ARFaceTrackingConfiguration.isSupported
      ? "使用 TrueDepth 鏡頭，精準度 ±2cm"
      : "使用一般鏡頭估算，精準度 ±10cm"
  }
}

/// 修改密碼的畫面
struct ChangePasscodeView: View {
  @Environment(SettingsViewModel.self) private var settings
  @Environment(\.dismiss) private var dismiss
  @State private var newCode = ""
  @State private var confirmCode = ""
  @State private var errorMessage = ""

  var body: some View {
    NavigationStack {
      VStack(spacing: 24) {
        Text("設定新密碼")
          .font(.title2.bold())

        SecureField("新的 4 位數密碼", text: $newCode)
          .keyboardType(.numberPad)
          .font(.title3)
          .multilineTextAlignment(.center)
          .onChange(of: newCode) { _, newValue in
            newCode = String(newValue.filter(\.isNumber).prefix(4))
          }

        SecureField("再輸入一次確認", text: $confirmCode)
          .keyboardType(.numberPad)
          .font(.title3)
          .multilineTextAlignment(.center)
          .onChange(of: confirmCode) { _, newValue in
            confirmCode = String(newValue.filter(\.isNumber).prefix(4))
          }

        if !errorMessage.isEmpty {
          Text(errorMessage)
            .foregroundStyle(.red)
        }

        Button("確認修改") {
          guard newCode == confirmCode else {
            errorMessage = "兩次密碼不一致"
            confirmCode = ""
            return
          }
          settings.parentalPasscode = newCode
          dismiss()
        }
        .buttonStyle(.borderedProminent)
        .disabled(newCode.count != 4 || confirmCode.count != 4)

        Spacer()
      }
      .padding(32)
      .toolbar {
        ToolbarItem(placement: .topBarLeading) {
          Button("取消") { dismiss() }
        }
      }
    }
  }
}
