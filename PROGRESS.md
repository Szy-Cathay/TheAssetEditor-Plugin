# 插件目录维护记录

本仓库收录 Szy-Cathay 的 AssetEditor 插件。用户入口为[中文目录](README.md)和[英文目录](README.en.md)。每个插件都有独立的源码、文档和发布页。

## 2026-12-12 迁移核对

| 插件 | 核对时的正式版 | 插件 ID | 维护入口 |
| --- | --- | --- | --- |
| BetterUI | [v0.1.3](https://github.com/Szy-Cathay/TheAssetEditor-Plugin-BetterUI/releases/tag/v0.1.3) | `better-ui` | [源码](https://github.com/Szy-Cathay/TheAssetEditor-Plugin-BetterUI) · [技术手册](https://github.com/Szy-Cathay/TheAssetEditor-Plugin-BetterUI/blob/main/TECHNICAL.md) |
| BlenderControls | [v0.1.0](https://github.com/Szy-Cathay/TheAssetEditor-Plugin-BlenderControls/releases/tag/v0.1.0) | `blender-controls` | [源码](https://github.com/Szy-Cathay/TheAssetEditor-Plugin-BlenderControls) · [技术手册](https://github.com/Szy-Cathay/TheAssetEditor-Plugin-BlenderControls/blob/main/TECHNICAL.md) |

[官方插件市场](https://theasseteditorgroup.github.io/TheAssetEditor-Plugins/)的[在线清单](https://theasseteditorgroup.github.io/TheAssetEditor-Plugins/plugins.json)已收录这两个版本。插件 ID、版本、仓库地址和 ZIP 的 SHA-256 均与各自的发布记录一致。BetterUI 无额外插件依赖，BlenderControls 依赖 `kitbash`。本次核对涵盖目录、链接和发布信息，实机验收范围见各插件技术手册。

## 接续维护

- 在对应的独立仓库开发、测试和发布。换设备时按该插件的技术手册获取宿主子模块并重建。
- 新增插件或更名时同步修改两份目录，检查官方市场条目和下载链接。首页使用各仓库的 `releases/latest`，常规发版无需改写本次核对记录。
- AE Appearance 已更名为 BetterUI。可查阅 [0.1.0 源码与文档](https://github.com/Szy-Cathay/TheAssetEditor-Plugin/tree/ae-appearance-v0.1.0/ae-appearance)、[旧版发布包](https://github.com/Szy-Cathay/TheAssetEditor-Plugin/releases/tag/ae-appearance-v0.1.0)或[迁移前的项目进度](https://github.com/Szy-Cathay/TheAssetEditor-Plugin/blob/9e7bc86a91d68122939fc8dde5846b23111b1f44/PROGRESS.md)。
