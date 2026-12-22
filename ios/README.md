# 忍界生存战 v3.7.2 · iOS 包体

`Payload/忍者生存战.app/` 是未签名的 iOS 目录结构：

- `www/` —— 游戏网页资源（WKWebView 加载）
- `Info.plist` —— Bundle ID `com.naruto.survival.ios`，版本 3.7.2 (372)，最低 iOS 14
- `main.m` —— iOS 壳源码（WKWebView 加载本地 index.html，竖屏）
- `LaunchScreen.storyboard`、`AppIcon*.png` —— 启动屏、图标

## 未签名测试包

在仓库根目录使用安装完整 Xcode 16.4 和 iOS SDK 的 Mac 运行 `bash ios/build.sh`。
脚本核对资源和版本，在临时目录编译 arm64 壳与启动屏，解包检查内容、执行权限、平台、最低系统和签名状态。仅退出码为 0 时使用本次输出 `ios/忍界生存战.ipa`，核对日志中的 SHA-256。失败时旧包可能仍在。

授权后可手动运行 Actions 中的 iOS unsigned test。成功会上传测试 artifact，保留一天，仓库有读取权限的用户可能下载。没有 Release 步骤。仓库中未找到明确的源码及素材分发许可，确认权利和可见范围前不要运行。

IPA 不能直接安装。需自行用匹配的开发证书、Bundle ID 和包含测试设备的描述文件签名，再验证签名并安装。真机断网测试冷启动、竖屏、触控选关与战斗、后台恢复。当前网页脚本未发现音频播放或持久存档实现。
