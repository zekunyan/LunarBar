<img src="./Icon.png" width="96">

# LunarBar

[![](https://img.shields.io/badge/Platform-macOS_26.0+-blue?color=007bff)](https://github.com/LunarBar-app/LunarBar/releases/latest) [![](https://github.com/LunarBar-app/LunarBar/actions/workflows/build-and-test.yml/badge.svg?branch=main)](https://github.com/LunarBar-app/LunarBar/actions/workflows/build-and-test.yml)

完全免费且开源的 Mac 状态栏极简日历，支持农历、公共假日、系统日历及提醒等功能。

## 本 Fork 的改动

本仓库是 [LunarBar](https://github.com/LunarBar-app/LunarBar) 的个人 Fork。在保留原版极简设计和日历功能的基础上，为不同屏幕尺寸及显示缩放设置增加了更灵活的日历面板整体缩放功能。

- 支持 **80%–160%** 的自定义缩放比例，精度为 1%，可通过滑块调整或直接输入百分比。
- 保留原有的「紧凑」「默认」「宽松」三种预设，支持恢复默认、输入校验及缩放比例持久化。
- 日历面板、字体、间距及日程详情统一缩放；调整比例后保留当前浏览月份及置顶状态。
- 补充相关本地化与测试，已在本地 Mac 验证。

**使用方式：** 打开日历面板的菜单，选择「外观」→「自定义缩放…」，输入所需比例后点击「确认更改」。

[查看与上游的完整代码差异](https://github.com/LunarBar-app/LunarBar/compare/main...zekunyan:main)

> [!NOTE]
> 下方安装说明（包括 Homebrew 和官方 Release）适用于上游原版，不包含本 Fork 的修改。若要使用自定义缩放功能，请克隆本仓库并使用 Xcode 打开 `LunarBar.xcodeproj` 编译运行。

<img src="./Screenshots/01.png" width="320" alt="截图 01"> <img src="./Screenshots/02.png" width="320" alt="截图 02">

> [!TIP]
> 在 [libremac.github.io](https://libremac.github.io/) 探索我们的其他免费开源应用。

## 安装 LunarBar

从 <a href="https://github.com/LunarBar-app/LunarBar/releases/latest" target="_blank">latest release</a> 获取 `LunarBar.dmg`，打开后将 `LunarBar.app` 拖拽至 `Applications` 即可。

<img src="./Screenshots/03.png" width="540" alt="安装 LunarBar">

LunarBar 会自动检查更新，你也可以在应用内手动检查更新，或者在 [releases](https://github.com/LunarBar-app/LunarBar/releases) 页面浏览历史版本。

如果你偏好使用 [Homebrew](https://brew.sh/) 安装，在终端运行 `brew install --cask lunarbar` 即可。

> 无需担心非 App Store 安装的可靠性，LunarBar 是沙盒应用，且经过签名和 [notarization](https://developer.apple.com/documentation/security/notarizing_macos_software_before_distribution) 认证。
>
> 兼容旧操作系统的历史版本：[macos-13](https://github.com/LunarBar-app/LunarBar/releases/tag/macos-13)、[macos-14](https://github.com/LunarBar-app/LunarBar/releases/tag/macos-14)、[macos-15](https://github.com/LunarBar-app/LunarBar/releases/tag/macos-15)。

## 使用 LunarBar 的理由

如果你是这类人，欢迎试试：

- 日常使用 Mac
- 需要查看农历
- 需要查看公共假日
- 喜欢极致的应用
- 喜欢简单的事物

请不要期待过高，LunarBar 的极简设计是经过深思熟虑的结果。当它不能满足你的需求时，不妨试试其他产品。

## 一些可能被问到的问题

本项目没有设立反馈渠道，所以在此解释一些常见问题。对于使用方面的疑问，请参考 [wiki](https://github.com/LunarBar-app/LunarBar/wiki) 以了解更多。

**为什么开发 LunarBar**

我们开发它纯粹是为了满足自己的需求，将它发布也只是以防万一你也需要。

**为什么不开发 iOS 版本**

我们没有这个需求，iOS 没有状态栏，且通知中心小组件已被废弃。

**为什么不开发小组件版本**

基于 SwiftUI 的“新”小组件即便到了 2024 年也不够完善，我们不想做。

**LunarBar 是怎么开发的**

如果你作为开发者对 LunarBar 的开发过程感兴趣，请参考[这篇文章](./DEV.md)。
