import SwiftUI

/// 距離指示器 HUD
/// 白話文：畫面左下角的小圓圈，顯示你離螢幕多遠。
///        綠色笑臉 = 安全距離，黃色驚嘆號 = 有點近了，紅色 X = 太近了！
///        旁邊會顯示幾公分，讓你知道要退多遠。
struct DistanceIndicatorView: View {
  let reading: DistanceReading

  var body: some View {
    HStack(spacing: 12) {
      // 狀態圓圈 + 圖示
      Circle()
        .stroke(reading.zone.tintColor, lineWidth: 3)
        .frame(width: 40, height: 40)
        .overlay {
          Image(systemName: reading.zone.iconName)
            .font(.system(size: 18))
            .foregroundStyle(reading.zone.tintColor)
        }
        .animation(.easeInOut(duration: 0.4), value: reading.zone.label)

      VStack(alignment: .leading, spacing: 2) {
        // 距離數字
        Text("\(reading.centimeters) cm")
          .font(.system(.headline, design: .rounded).bold())
          .monospacedDigit()
          .foregroundStyle(.white)

        // 狀態文字
        Text(reading.zone.label)
          .font(.caption)
          .foregroundStyle(reading.zone.tintColor)
      }
    }
    .padding(.horizontal, 16)
    .padding(.vertical, 12)
    .background(.ultraThinMaterial, in: Capsule())
  }
}

#Preview {
  ZStack {
    Color.black
    VStack(spacing: 20) {
      DistanceIndicatorView(
        reading: DistanceReading(meters: 0.45, zone: .safe, timestamp: .now)
      )
      DistanceIndicatorView(
        reading: DistanceReading(meters: 0.30, zone: .warning, timestamp: .now)
      )
      DistanceIndicatorView(
        reading: DistanceReading(meters: 0.20, zone: .danger, timestamp: .now)
      )
    }
  }
}
