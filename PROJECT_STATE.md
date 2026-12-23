# 忍界生存战 iOS 项目状态

更新日期：2026-12-23

## 当前阶段（2026-12-23 19:10 UTC+8）
- 用户要求构建最新版本 iOS IPA。上游 c22528457-max/Naruto 构建前更新至 v4.0.4：源码 962b69c5e5e0a6a1fbbbcd931b731c68c1e69ba9（19:07:14），main 95ece32c6a577556a9870741140ea4d6e0507901（19:09:34，仅 APK 发布），原 Android versionName 4.0.4/versionCode 396。4.0.4 原版相对 4.0.3 唯一 web 改动为完全体须佐不绘普通斑模型，原始 render.js Git blob 50119092f8d582f80e3f1e5d6c8f98d42d7335b8 已回放验证。保留此上游改进，再叠加下方本地修复。已同步 7 个 web 文件；全部原图片/图标未变。修正上游显示中滞后的版本号和 PWA 缓存名，保留 WKWebView 本地加载、不注册 SW、原 Bundle ID 与 iOS14/arm64。
- 保留 Codemagic M2 Xcode16.4 手动流程，ZIP 使用 ASCII IPA 文件名和 STORE（不重复压缩 IPA），逐字节核验、CRC 和 SHA256；Android/Pages 仅手动，不自动构建或发布。不运行旧的安卓跨仓库发布步骤。
- 7 个上游变动源码均比对原始 Git blob SHA；核心代码原样同步，render.js 改两处版本文案，并按用户追加的斑模型消失问题修复。JS 语法、Info.plist、构建配置、手动触发与资源一致性检查通过。Node 实际运行 5 个角色战斗循环，斑完整须佐双刀及地裂斩四向测试通过。用实际 Canvas 720×1280 比较确认：完全体须佐能乎左/右/上方向的躯干被两次世界坐标平移移出画面（双臂仍在），修正为局部步态位移；天碍震星不透明双面须佐/陨石遮挡斑本人，调整为先绘特效再绘角色，避免重复绘制。修复前后实际画布像素：左 4464→14594、右 4464→15458、上 5056→23093、下保持 26326；陨石时红甲角色像素 0→443（与普通角色 443 一致）。非 iOS 真机验证；Linux Chromium 缺失，浏览器回归暂未完成。当前等待实际 macOS 构建、IPA 核验及手机真机测试；3.7.2 的成功仅是旧版证据。

## 旧版历史（3.7.2）
- 已登记项目三（火影忍者小游戏 iOS 版），独立仓库 `LEC216/Naruto-iOS`、分支 `main`。
- 基线为导入的忍界生存战 v3.7.2（372），登记前 main 提交 `c9307442c38ba3659eb75943f55880f1db5089f8`。GitHub ARM/Intel 尝试均未获得 macOS 构建机；Codemagic 备选流程已实际生成测试 IPA，用户下载 ZIP 尾部被截断，已重建并校验 IPA/ZIP，已交付，2026-12-23 08:08 用户确认火影忍者测试运行没问题，首轮 iPhone 真机测试通过。

## 已完成
- 远端仓库、main、现有 README 及源码目录可读；独立 Codex 云配置 `Naruto-iOS` 已发布并绑定该仓库 main。本次容器再次继承旧身份，已在本仓库配置并核验实际作者和提交者。新容器需再次核对。
- 现有目录：`web/` 游戏逻辑与网页资源；`ios/` 含 WKWebView 壳、包体目录、图标及 `build.sh`；`android/` 为已有安卓壳，当前目标仅 iOS。
- iOS README 显示包名 `com.naruto.survival.ios`、最低 iOS 14、目标 arm64。已在恢复的测试 IPA 中静态核实该包名、最低系统版本及架构。

## 进行中
- 手动构建流程已提交 main（`9242a5d`），首次 [Actions 构建](https://github.com/LEC216/Naruto-iOS/actions/runs/51079699213) 前三次未分配构建机，第四次仍排队时按授权取消。四次均为 runner_id=0、steps=[]，未上传产物，无法判断编译结果。23:31 按用户授权在同一原始记录重排第 5 次（macos-15），截止 00:18 该记录已至第 7 次尝试，job 157805954079 cancelled，runner_id=0、steps=[]，仍未获得机器，未开始编译。00:36 第 8 次同样取消（runner_id=0、steps=[]）；00:37 用户重排第 9 次（job 157833678553），最终亦取消，runner_id=0、steps=[]。两套资源的 67 个共享非入口文件一致，离线 Chromium 请求映射测试进入战斗；后续 Codemagic 测试 IPA 已由用户在 iPhone 测试运行正常。

- Intel 复验（`5086ae1`，[Actions 构建](https://github.com/LEC216/Naruto-iOS/actions/runs/51092146020)）23:26 结束，job 157764760262 已取消，runner_id=0、steps=[]，未开始编译。

- 00:42 经用户同意新增 `codemagic.yaml`（`dac9c1a`），使用独立 Codemagic M2、Xcode 16.4，调用原 `ios/build.sh` 并校验 ZIP 中的未签名 IPA 与原文件一致；输出 `Naruto-iOS-3.7.2-372-unsigned.zip`，仅手动触发，无发布配置。用户已连接仓库并手动开始构建（Codemagic 首次构建）。用户下载的 9,191,424 字节 ZIP 缺少尾部，外层 deflate 数据短 1,527 字节，内层 IPA 中央目录截断，但所有 95 条本地文件/目录记录、CRC 和实际数据完整；81 个仓库原样资源 Git blob hash 一致，编译的 storyboard 和原生可执行文件均在包内。已恢复 IPA（SHA256 `a82a36f3ed14e1a730e470b67658bebfd103a770cdf6f48fb340890c865d92d2`）和仅含 ASCII 命名 IPA 的 ZIP（SHA256 `4d73b5c5862d7739f431cff5fb3827edac2081e7b5ec5d87ea9234488ccfa98b`），两层均通过 CRC/解压检查。核验 bundle ID `com.naruto.survival.ios`、3.7.2(372)、arm64、iOS 14.0、Mach-O 无签名及嵌入描述文件。已私下交付用户；不是原始同字节 IPA，用户于 08:08 确认测试运行正常（具体机型、战斗、存档及各功能逐项结果未提供）。

## 卡点与待验证
- 新增 iOS 工作流仅支持手动触发。安卓工作流包含指向原仓库的硬编码发布地址，未经核对修正及用户明确授权不得运行。
- 用户确认拥有现有游戏代码和素材的分发授权，第三方授权未经独立审计。Linux 缺少 Xcode；Codemagic 已生成含原生 Mach-O 的测试包，已完成恢复和静态核验；首轮真机测试运行已由用户确认正常，尚待逐项验证战斗、存档及退出重进等功能。

## 下一步
- 已完成用户批准的 macos-15-intel 手动复验一次，仍未分配机器。保留 Xcode 16.4 和 iOS arm64 目标，原 macOS 构建记录第 9 次已取消。本次采用 Codemagic，用户已确认 iPhone 测试运行正常；按后续需求逐项验证功能，未获授权不发布。后续若下载仍截断，优先核对完整字节数和 SHA256；无需重复编译来修复下载截断。不发布 Release，不擅自重跑。

## 关键决定
- 与 LECM iOS、LECM-Android 独立维护，不能混用源码、日志或配置。
- GitHub 账号 LEC216，提交前核实作者和提交者为其实我也没上过学及已确认邮箱；保留原项目历史及署名。
- 未完成的构建或真机测试不得记为通过。
