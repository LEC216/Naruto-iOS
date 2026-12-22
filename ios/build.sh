#!/bin/bash
# 在安装了 Xcode / Command Line Tools 的 Mac 上运行，生成可安装的 .ipa
set -e
cd "$(dirname "$0")"
APP="Payload/忍者生存战.app"
# 只编译 arm64 的可执行文件
xcrun -sdk iphoneos clang -arch arm64 -fobjc-arc -miphoneos-version-min=14.0 \
  -framework UIKit -framework WebKit \
  main.m -o "$APP/忍界生存战"
# 精简图标（App Store 要求 1024 图标）
mkdir -p "$APP/AppIcon.appiconset" 2>/dev/null || true
rm -rf "$APP/AppIcon.appiconset"
# Info.plist 已有；如需真机安装，请先把 Bundle ID / 开发者证书改成你自己的
rm -f 忍界生存战.ipa
zip -qr 忍界生存战.ipa Payload
echo "已生成 忍界生存战.ipa（未签名）。真机安装请用 Xcode 打开或使用重签名工具。"
