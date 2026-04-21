# App 審查備註

## 給 Apple 審查員的備註（Review Notes）

以下內容貼到 App Store Connect 的「App 審查資訊」→「備註」欄位：

---

### 英文版（建議使用英文，審查員較容易理解）

```
EYE GUARD VIDEO - App Review Notes

1. CAMERA USAGE
This app uses the front-facing camera to detect the distance between the user's face and the screen in real-time. The purpose is to protect children's eyesight by blurring the video content when the viewing distance is too close.

- No photos or videos are captured or stored
- All face detection processing is done on-device using ARKit (TrueDepth devices) or Vision framework (all other devices)
- No data is transmitted to any server
- The app does NOT perform facial recognition — it only measures distance

2. WEB CONTENT
The app embeds YouTube (m.youtube.com) and YouTube Kids (youtubekids.com) via WKWebView. The core value of this app is NOT the web content itself, but the unique eye protection features:
- Real-time face distance detection
- Progressive blur overlay based on distance
- Parental controls with passcode lock
- Customizable safe viewing distance

The web browser is a delivery mechanism for video content; the eye protection layer is the app's unique functionality that cannot be replicated by Safari alone.

3. PARENTAL CONTROLS
- Settings page is locked behind a 4-digit passcode
- Children cannot disable the eye protection feature
- Passcode is stored securely in the device Keychain

4. TESTING INSTRUCTIONS
- Allow camera access when prompted
- Hold the device at arm's length (~40cm) — the video should be clear
- Move the device closer to your face (~20cm) — the video should gradually blur
- The distance indicator (bottom-left) shows real-time distance in cm
- Tap the gear icon on the home screen to test parental lock (set a passcode on first use)

5. DEMO CREDENTIALS
No login required. The app works entirely offline except for loading YouTube web content.
```

---

### 中文版（備用）

```
護眼影音 — 審查備註

1. 相機用途
本 App 使用前置鏡頭即時偵測使用者臉部與螢幕的距離，目的是保護兒童視力。
當觀看距離過近時，影片畫面會自動變模糊。
- 不會拍照或錄影
- 所有處理都在裝置上完成（ARKit 或 Vision 框架）
- 不傳送任何資料到伺服器
- 不進行臉部辨識，僅偵測距離

2. 網頁內容
App 透過 WKWebView 載入 YouTube 和 YouTube Kids。
本 App 的核心價值不是網頁內容，而是獨特的護眼功能：
即時距離偵測、漸進式模糊、家長密碼鎖、自訂安全距離。

3. 測試步驟
- 允許相機權限
- 手持裝置約 40cm 觀看 → 影片清晰
- 拉近到約 20cm → 影片漸漸變模糊
- 左下角可看到即時距離（公分）
- 點首頁齒輪圖示測試家長密碼功能

4. 不需要登入帳號。
```
