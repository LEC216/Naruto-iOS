# 忍界生存战 · 源码

「忍界生存战」v4.0.4 的游戏源码（iOS 适配），包含：

| 目录 | 内容 |
| --- | --- |
| `web/` | 游戏本体：HTML + JavaScript + 图片资源的网页版（同时可当 PWA 用） |
| `android/` | 安卓壳工程（Java + WebView），把 `web/` 打进 APK（包名 `com.naruto.survival`） |
| `ios/` | iOS 包体（WKWebView 壳），需在 Mac 上用 Xcode 编译签名 |
| `.github/workflows/` | 自动构建安卓 APK 的工作流 |

## 安卓版

- 游戏逻辑和画面全部在 `web/` 里：`index.html`、`core.js`、`render.js`、`main.js`、`assets/`。
- 安卓壳 `android/app/src/main/java/com/naruto/survival/MainActivity.java` 只用 WebView 加载 `file:///android_asset/web/index.html`（全屏竖屏、返回键处理）。
- 用 Android Studio 打开 `android/` 目录即可构建；或推送后到 GitHub 仓库的 **Actions → Build Android APK** 运行工作流，在产物里下载 `忍界生存战-debug-apk`。
- 命令行构建：
  ```bash
  cd android
  gradle assembleDebug
  # 产物：app/build/outputs/apk/debug/app-debug.apk
  ```
  本地构建前先 `cp -r web android/app/src/main/assets/web`（工作流里已自动处理）。

## 网页版 / 苹果手机

- 网页版可以直接玩：`cd web && python3 serve.py`，然后浏览器打开 `http://127.0.0.1:8765/`。
- 已配置 GitHub Pages：手动运行 Pages 工作流后，`.github/workflows/pages.yml` 会把 `web/` 发布到：
  `https://c22528457-max.github.io/Naruto/`
  iPhone 用 Safari 打开该链接，点「分享 → 添加到主屏幕」即可像 App 一样使用。

## iOS 包体

`ios/` 里是 Cordova 结构的 `.ipa` 目录、`Info.plist`、`main.m`（WKWebView 壳）、`LaunchScreen.storyboard`、图标和 `build.sh`。
iOS 应用必须用苹果开发者证书签名，请在 Mac 上按 `ios/README.md` 编译签名。

## 版本

iOS v4.0.4（396），包名 `com.naruto.survival.ios`；安卓壳保留旧版本配置。
