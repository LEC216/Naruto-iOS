# 忍界生存战 v3.7.2 · iOS 包体

`Payload/忍者生存战.app/` 是未签名的 iOS 目录结构：

- `www/` —— 游戏网页资源（WKWebView 加载）
- `Info.plist` —— Bundle ID `com.naruto.survival.ios`，版本 3.7.2 (372)，最低 iOS 14
- `main.m` —— iOS 壳源码（WKWebView 加载本地 index.html，竖屏）
- `LaunchScreen.storyboard`、`AppIcon*.png` —— 启动屏、图标

## 出包

需要 Mac + Xcode：

```bash
./build.sh
```

脚本会编译 arm64 可执行文件并打包成 `忍界生存战.ipa`。之后用 Xcode 选自己的签名团队，连上 iPhone 安装；或用 Archive / TestFlight 分发。

没有 Mac 也可以直接用 `web/` 的 GitHub Pages 链接在 iPhone 上玩并添加到主屏幕。
