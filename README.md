# TheAssetEditor-Plugin

**中文** | [English](README.en.md)

AssetEditor 的外部文件夹插件开发与维护仓库。

> [!IMPORTANT]
> **当前交付按插件选用源码构建的宿主。** AE Appearance 与 Blender Controls 使用不同的宿主提交，两个构建均显示 `0.79.0`（`net10.0-windows`）。请先核对插件说明与完整宿主提交。 [宿主基线](PROGRESS.md#asseteditor-宿主基线) · [官方 Releases](https://github.com/donkeyProgramming/TheAssetEditor/releases)

## 插件索引

- **BetterUI `0.1.1`（原 AE Appearance，已迁移至独立仓库并申请上架官方插件市场）**：为 AssetEditor 提供中性炭黑／清爽纸白／跟随 AE 三套主题、五种强调色、三档密度与字号缩放，覆盖主窗口、Kitbasher、动画、3D 与可视化、文档、音频、音乐编辑器及常用独立弹窗，支持实时预览与一键恢复原生界面。
  - **独立维护仓库（推荐）**：[Szy-Cathay/TheAssetEditor-Plugin-BetterUI](https://github.com/Szy-Cathay/TheAssetEditor-Plugin-BetterUI) · [最新 Release `v0.1.1`](https://github.com/Szy-Cathay/TheAssetEditor-Plugin-BetterUI/releases/tag/v0.1.1) · [官方插件市场收录 PR #3](https://github.com/TheAssetEditorGroup/TheAssetEditor-Plugins/pull/3)
  - 历史归档（`AE Appearance 0.1.0`）：[中文说明](ae-appearance/README.md) · [English README](ae-appearance/README.en.md) · [技术手册](ae-appearance/TECHNICAL.md) · [历史 Release](https://github.com/Szy-Cathay/TheAssetEditor-Plugin/releases/tag/ae-appearance-v0.1.0) · [仓库内历史 ZIP](ae-appearance/packages/ae-appearance-0.1.0.zip)
- **Blender Controls / Blender 式操作**为 Kitbash 视口提供 AECN 式导航和即时原生切换。Phase 1 测试包 `0.1.0-test.3` 已验收，待上游 PR 1、PR 2 及插件 Phase 2 完成后正式发布。 [插件说明](ae-blender-controls/README.md)

## 安装与回退

1. 核对用于启动的 AE 可执行文件来自插件说明中的兼容源码提交，确认依赖后关闭 AE。
2. 从 [Releases](https://github.com/Szy-Cathay/TheAssetEditor-Plugin/releases) 或仓库 `packages/` 下载对应 ZIP，将压缩包中的 `<PluginId>/` 目录解压到 `%USERPROFILE%\AssetEditor\Plugins\`，确认 `plugin.json` 位于 `<PluginId>/` 目录内。更新时先移出旧版目录，再放入新版。
3. 启动已核对的 AE，在 **设置 → 插件** 核对插件版本和加载状态，也可在宿主启动日志中复核实际加载路径。

回退时关闭 AE，移出当前插件目录，按需放回兼容的旧版目录；也可在 **设置 → 插件** 禁用插件，重启后生效。AE Appearance 自带的「一键恢复 AE 原生界面」会立即撤销当前会话中的外观改动。

## 开发入口

- [项目进度、宿主基线与换设备接续](PROGRESS.md)
- [项目约定](AGENTS.md)
- [正式包的收尾安装规则](AGENTS.md#项目收尾与接续)
