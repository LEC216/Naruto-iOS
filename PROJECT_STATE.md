# 忍界生存战 iOS 项目状态

更新日期：2026-12-22

## 当前阶段
- 已登记项目三（火影忍者小游戏 iOS 版），独立仓库 `LEC216/Naruto-iOS`、分支 `main`。
- 基线为导入的忍界生存战 v3.7.2（372），登记前 main 提交 `c9307442c38ba3659eb75943f55880f1db5089f8`。首次 iOS 测试构建未分配 macOS runner，两次尝试均结束，未执行原生编译；尚无测试 IPA，未进行真机验证。

## 已完成
- 远端仓库、main、现有 README 及源码目录可读；独立 Codex 云配置 `Naruto-iOS` 已发布并绑定该仓库 main。本地 work 已快进至 origin/main 0e34b98，容器初始 Git 身份为來一場僞戀，已纠正全局配置并核验实际作者及提交者均为其实我也没上过学及已确认邮箱。新容器需再次核对。
- 现有目录：`web/` 游戏逻辑与网页资源；`ios/` 含 WKWebView 壳、包体目录、图标及 `build.sh`；`android/` 为已有安卓壳，当前目标仅 iOS。
- iOS README 显示包名 `com.naruto.survival.ios`、最低 iOS 14、目标 arm64。此为现有源码描述，未验证实际 IPA。

## 进行中
- 手动构建流程已提交 main（`9242a5d`），首次 [Actions 构建](https://github.com/LEC216/Naruto-iOS/actions/runs/51079699213) 截至 22:48，两次尝试均为 job cancelled（runner_id=0、steps=[]，日志不存在），GitHub run 终态 failure，未上传产物。两套资源的 67 个共享非入口文件一致，离线 Chromium 请求映射测试进入战斗，尚未验证 WKWebView。

## 卡点与待验证
- 新增 iOS 工作流仅支持手动触发。安卓工作流包含指向原仓库的硬编码发布地址，未经核对修正及用户明确授权不得运行。
- 用户确认拥有现有游戏代码和素材的分发授权，第三方授权未经独立审计。Linux 缺少 Xcode，编译、验包、自签与真机运行待验证。

## 下一步
- 用户已批准且已提交构建修复并手动运行一次 iOS 工作流，仅将核验成功的未签名测试 IPA 上传至公开 Actions，保留一天。不得发布 Release 或擅自重跑。项目切换后仍跟进本次构建结果，本次监控已结束；若用户决定继续项目，先获准后选择可用 macOS runner 并手动复验，再验证 IPA。

## 关键决定
- 与 LECM iOS、LECM-Android 独立维护，不能混用源码、日志或配置。
- GitHub 账号 LEC216，提交前核实作者和提交者为其实我也没上过学及已确认邮箱；保留原项目历史及署名。
- 未完成的构建或真机测试不得记为通过。
