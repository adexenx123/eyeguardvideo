import SwiftUI
import WebKit

/// 影片播放頁面
/// 白話文：這是看影片的主畫面。
///        為了避免 iOS 導航列和 YouTube 網頁頂部的按鈕重疊（會誤按），
///        我們把 iOS 預設的導航列藏起來，改用右側邊緣的浮動按鈕。
///
///        畫面分成五層（從底到上）：
///        第 1 層：YouTube 網頁
///        第 2 層：模糊效果（靠太近就會變糊）
///        第 3 層：右側浮動控制列（返回 + HUD 開關）
///        第 4 層：左下角距離指示器
///        第 5 層：相機權限提示（如果沒有相機權限）
struct PlayerView: View {
  @Environment(\.dismiss) private var dismiss
  @State private var viewModel: PlayerViewModel
  @State private var refreshTrigger = UUID()  // 用來觸發 WebView 刷新
  @State private var goBackTrigger = UUID()  // 用來觸發網頁返回
  @State private var goForwardTrigger = UUID()  // 用來觸發網頁前進
  @State private var dragStartX: CGFloat = 0  // 記錄拖動起點（網頁前進/返回）
  @State private var capsuleOffset = CGSize.zero  // 膠囊操作欄的偏移量

  init(videoApp: VideoApp, safeDistance: Double) {
    _viewModel = State(
      initialValue: PlayerViewModel(videoApp: videoApp, safeDistance: safeDistance)
    )
  }

  var body: some View {
    GeometryReader { geo in
    ZStack {
      // 第 1 層：網頁內容
      // 白話文：頂部保留安全區域（讓 YouTube 搜尋列不會被 iPad 的時間/WiFi 擋住）
      //        底部延伸到邊緣（讓影片畫面填滿下方）
      if let url = viewModel.videoApp.url {
        WebViewRepresentable(
          url: url,
          refreshTrigger: refreshTrigger,
          goBackTrigger: goBackTrigger,
          goForwardTrigger: goForwardTrigger
        )
        .ignoresSafeArea(edges: .bottom)
        .gesture(DragGesture()
          .onChanged { gesture in
            if dragStartX == 0 {
              dragStartX = gesture.location.x
            }
          }
          .onEnded { gesture in
            let endX = gesture.location.x
            let distance = endX - dragStartX
            let threshold: CGFloat = 100  // 需要滑動至少 100 點才算有效

            if distance > threshold {
              // 從左向右滑動 → 網頁返回
              print("👈 從左向右滑動，執行返回")
              goBackTrigger = UUID()
            } else if distance < -threshold {
              // 從右向左滑動 → 網頁前進
              print("👉 從右向左滑動，執行前進")
              goForwardTrigger = UUID()
            }

            dragStartX = 0  // 重置拖動起點
          }
        )
      }

      // 第 2 層：模糊覆蓋層
      BlurOverlayView(manager: viewModel.blurManager)
        .ignoresSafeArea(edges: .bottom)
        .allowsHitTesting(false)

      // 第 3 層：右側浮動控制列
      VStack {
        Spacer()
        floatingControls
          .padding(.trailing, 12)
          .padding(.bottom, 100) // 避開 YouTube 底部標籤列
        // 距離指示器放在控制列下方
      }
      .frame(maxWidth: .infinity, alignment: .trailing)
      .offset(capsuleOffset)  // 應用膠囊的拖動偏移
      .gesture(DragGesture()
        .onChanged { gesture in
          // 白話文：用戶正在拖動膠囊，實時更新位置
          capsuleOffset = gesture.translation
        }
        .onEnded { gesture in
          // 白話文：用戶放開，膠囊停留在新位置，但要檢查邊界
          // 膠囊寬度約 56 pt（44 + 4+4 padding），高度約 200 pt
          let capsuleWidth: CGFloat = 56
          let capsuleHeight: CGFloat = 200
          let padding: CGFloat = 12

          // 限制 X 軸（左右邊界）
          let minX = -geo.size.width + capsuleWidth + padding
          let maxX = padding
          var finalOffsetX = capsuleOffset.width
          if finalOffsetX < minX { finalOffsetX = minX }
          if finalOffsetX > maxX { finalOffsetX = maxX }

          // 限制 Y 軸（上下邊界）
          let minY = -geo.size.height + capsuleHeight + 100  // 底部留 100 pt 給 YouTube 標籤列
          let maxY = geo.size.height - capsuleHeight - 100
          var finalOffsetY = capsuleOffset.height
          if finalOffsetY < minY { finalOffsetY = minY }
          if finalOffsetY > maxY { finalOffsetY = maxY }

          // 用動畫平滑靠邊
          withAnimation(.easeInOut(duration: 0.2)) {
            capsuleOffset = CGSize(width: finalOffsetX, height: finalOffsetY)
          }
        }
      )

      // 第 4 層：左下角距離指示器
      if viewModel.showDistanceIndicator {
        VStack {
          Spacer()
          DistanceIndicatorView(reading: viewModel.currentReading)
            .padding(.leading, 12)
            .padding(.bottom, 100)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .transition(.opacity)
      }

      // 第 5 層：相機權限提示
      if viewModel.cameraPermissionDenied {
        CameraPermissionView()
          .frame(maxWidth: .infinity, maxHeight: .infinity)
          .background(.black.opacity(0.6))
          .transition(.opacity)
      }
    }
    .animation(.easeInOut, value: viewModel.cameraPermissionDenied)
    .navigationBarHidden(true)
    .task {
      await viewModel.start()
    }
    .onDisappear {
      viewModel.stop()
    }
    .onReceive(
      NotificationCenter.default.publisher(
        for: UIApplication.didEnterBackgroundNotification)
    ) { _ in
      viewModel.stop()
    }
    .onReceive(
      NotificationCenter.default.publisher(
        for: UIApplication.willEnterForegroundNotification)
    ) { _ in
      Task { await viewModel.start() }
    }
    }
  }

  /// 右側浮動控制列
  /// 白話文：放在畫面右邊中下方的小按鈕群組
  ///        - 「◄ 網頁返回」或 從左向右滑動
  ///        - 「✕ 返回首頁」
  ///        - 「🔄 刷新」
  ///        - 「👁️ 距離指示器開關」
  ///        用半透明膠囊形狀，不會擋到 YouTube 的操作
  ///        也支援手勢：從右向左滑動執行前進、從左向右滑動執行返回
  private var floatingControls: some View {
    VStack(spacing: 12) {
      // 網頁返回按鈕
      Button {
        goBackTrigger = UUID()  // 觸發 WebView 執行 history.back()
      } label: {
        Image(systemName: "chevron.left")
          .font(.system(size: 14, weight: .bold))
          .foregroundStyle(.white)
          .frame(width: 44, height: 44)
      }

      // 返回首頁按鈕
      Button {
        dismiss()
      } label: {
        Image(systemName: "xmark")
          .font(.system(size: 14, weight: .bold))
          .foregroundStyle(.white)
          .frame(width: 44, height: 44)
      }

      // 分隔線
      Divider()
        .frame(width: 24)
        .background(.white.opacity(0.3))

      // 刷新按鈕
      Button {
        print("🔄 刷新頁面")
        refreshTrigger = UUID()  // 改變 UUID 觸發 WebView 重新載入
      } label: {
        Image(systemName: "arrow.clockwise")
          .font(.system(size: 14, weight: .semibold))
          .foregroundStyle(.white)
          .frame(width: 44, height: 44)
      }

      // HUD 開關
      Button {
        viewModel.showDistanceIndicator.toggle()
      } label: {
        Image(
          systemName: viewModel.showDistanceIndicator
            ? "eye.fill" : "eye.slash.fill"
        )
        .font(.system(size: 14, weight: .semibold))
        .foregroundStyle(.white)
        .frame(width: 44, height: 44)
      }
    }
    .padding(.vertical, 8)
    .padding(.horizontal, 4)
    .background(.black.opacity(0.5), in: Capsule())
  }
}
