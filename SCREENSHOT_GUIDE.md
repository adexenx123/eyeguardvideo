# App Store 預覽圖截圖指南

## 快速開始

### 1️⃣ 在 Xcode 中打開預覽

```bash
open -a Xcode EyeGuardVideo.xcodeproj
```

導航到：
```
EyeGuardVideo/Features/Preview/AppStorePreviewView.swift
```

### 2️⃣ 在 Simulator 中運行

#### iPhone 預覽截圖（1284 × 2778px）

1. 選擇 **iPhone 15 Pro** Simulator
2. Product → Scheme → Run AppStorePreviewView
3. 逐一選擇場景：
   - **iPhone 1**: 首頁基礎版 → CMD+S 截圖
   - **iPhone 2**: 精選頻道版
   - **iPhone 3**: 我的頻道版
   - **iPhone 4**: 完整首頁
   - **iPhone 5**: 播放器（安全狀態）
   - **iPhone 6**: 播放器（距離過近）
   - **iPhone 7**: 設定距離
   - **iPhone 8**: 我的頻道清單
   - **iPhone 9**: 新增頻道 Sheet
   - **iPhone 10**: 訂閱頁面

#### iPad 預覽截圖（2048 × 2732px）

1. 選擇 **iPad Air** Simulator（橫向）
2. 重複上述步驟，選擇 iPad 1-10 場景
3. CMD+S 截圖

### 3️⃣ 自動導出為指定尺寸

使用 xcrun 工具自動截圖並轉換尺寸：

```bash
# iPhone (1284 × 2778)
xcrun simctl screenshot booted ~/Desktop/iPhone1.png

# iPad (2048 × 2732)
xcrun simctl screenshot booted ~/Desktop/iPad1.png
```

### 4️⃣ 批量調整尺寸

```bash
# 使用 ImageMagick
brew install imagemagick

# iPhone 調整為 1284x2778
mogrify -resize 1284x2778 ~/Desktop/iPhone*.png

# iPad 調整為 2048x2732
mogrify -resize 2048x2732 ~/Desktop/iPad*.png
```

## 預覽場景清單

### iPhone 10 場景
1. 首頁基礎版（YouTube + YouTube Kids）
2. 首頁精選頻道（4 個推薦頻道水平滾動）
3. 首頁我的頻道（2 個自訂頻道）
4. 首頁完整版（精選 + 我的頻道）
5. 播放器（綠色距離指示，安全狀態）
6. 播放器（紅色距離指示，距離過近 + 模糊）
7. 設定頁（距離滑桿 20-60cm）
8. 設定頁（我的頻道清單，支援滑動刪除）
9. 新增頻道 Sheet（輸入名稱 + URL）
10. 訂閱頁面（$9.99/年，功能對比表）

### iPad 10 場景
同上，但採用橫向佈局，充分利用寬度。

---

**提示：** 如果 Preview Canvas 不顯示，點擊 Editor 右上角的 **Canvas** 按鈕重新啟用預覽。
