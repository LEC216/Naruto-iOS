# 忍界生存战 iOS 项目状态

更新日期：2026-12-23

## 当前阶段
- 已登记项目三（火影忍者小游戏 iOS 版），独立仓库 `LEC216/Naruto-iOS`、分支 `main`。
- 基线为导入的忍界生存战 v3.7.2（372），登记前 main 提交 `c9307442c38ba3659eb75943f55880f1db5089f8`。首次 iOS 测试构建及 Intel 复验均未获得 macOS 构建机，未执行原生编译；尚无测试 IPA，未进行真机验证。

## 已完成
- 远端仓库、main、现有 README 及源码目录可读；独立 Codex 云配置 `Naruto-iOS` 已发布并绑定该仓库 main。本次容器再次继承旧身份，已在本仓库配置并核验实际作者和提交者。新容器需再次核对。
- 现有目录：`web/` 游戏逻辑与网页资源；`ios/` 含 WKWebView 壳、包体目录、图标及 `build.sh`；`android/` 为已有安卓壳，当前目标仅 iOS。
- iOS README 显示包名 `com.naruto.survival.ios`、最低 iOS 14、目标 arm64。此为现有源码描述，未验证实际 IPA。

## 进行中
- 手动构建流程已提交 main（`9242a5d`），首次 [Actions 构建](https://github.com/LEC216/Naruto-iOS/actions/runs/51079699213) 前三次未分配构建机，第四次仍排队时按授权取消。四次均为 runner_id=0、steps=[]，未上传产物，无法判断编译结果。23:31 按用户授权在同一原始记录重排第 5 次（macos-15），截止 00:18 该记录已至第 7 次尝试，job 157805954079 cancelled，runner_id=0、steps=[]，仍未获得机器，未开始编译。00:36 第 8 次同样取消（runner_id=0、steps=[]）；00:37 用户重排第 9 次（job 157833678553），待分配机器。两套资源的 67 个共享非入口文件一致，离线 Chromium 请求映射测试进入战斗，尚未验证 WKWebView。

- Intel 复验（`5086ae1`，[Actions 构建](https://github.com/LEC216/Naruto-iOS/actions/runs/51092146020)）23:26 结束，job 157764760262 已取消，runner_id=0、steps=[]，未开始编译。

- 00:42 经用户同意新增 `codemagic.yaml`（`dac9c1a`），使用独立 Codemagic M2、Xcode 16.4，调用原 `ios/build.sh` 并校验 ZIP 中的未签名 IPA 与原文件一致；输出 `Naruto-iOS-3.7.2-372-unsigned.zip`，仅手动触发，无发布配置。用户已连接 Codemagic 仓库，待手动开始构建及实际验证。

## 卡点与待验证
- 新增 iOS 工作流仅支持手动触发。安卓工作流包含指向原仓库的硬编码发布地址，未经核对修正及用户明确授权不得运行。
- 用户确认拥有现有游戏代码和素材的分发授权，第三方授权未经独立审计。Linux 缺少 Xcode，编译、验包、自签与真机运行待验证。

## 下一步
- 已完成用户批准的 macos-15-intel 手动复验一次，仍未分配机器。保留 Xcode 16.4 和 iOS arm64 目标，原 macOS 构建记录第 9 次待分配机器；Codemagic 为备选独立构建机，用户手动选择 main 后启动，核验 ZIP 及内部 IPA。GitHub Actions 产物仍仅保留一天；不发布 Release，不擅自重跑。

## 关键决定
- 与 LECM iOS、LECM-Android 独立维护，不能混用源码、日志或配置。
- GitHub 账号 LEC216，提交前核实作者和提交者为其实我也没上过学及已确认邮箱；保留原项目历史及署名。
- 未完成的构建或真机测试不得记为通过。
