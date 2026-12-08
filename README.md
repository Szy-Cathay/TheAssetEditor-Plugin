# TheAssetEditor-Plugin

AssetEditor 的外部文件夹插件开发与维护仓库。

> **当前需自行构建宿主。** AssetEditor 上游尚未提供支持外部文件夹插件的官方 Release。请使用 `donkeyProgramming/TheAssetEditor` 的 `master` 源码提交 `c63224676a92675812b85cc13dbc3a8c180d9319` 构建 AE `0.79.0`（`net10.0-windows`）。上游发布含该加载器的正式版本后，按插件的兼容性记录选择宿主。 [上游源码](https://github.com/donkeyProgramming/TheAssetEditor) · [官方 Release](https://github.com/donkeyProgramming/TheAssetEditor/releases)

## 插件索引

- **AE Appearance `0.1.0`** 提供深浅主题、强调色、字号和密度设置，覆盖主窗口、Kitbasher、动画、3D 与可视化、文档、音频、音乐编辑器及常用对话框。需要上述源码构建的 AE `0.79.0`。 [插件说明](ae-appearance/README.md) · [正式 ZIP](ae-appearance/packages/ae-appearance-0.1.0.zip)

## 安装与回退

1. 核对用于启动的 AE 可执行文件来自插件说明中的兼容源码提交，确认依赖后关闭 AE。
2. 将 ZIP 中的 `<PluginId>/` 解压到 `%USERPROFILE%\AssetEditor\Plugins\`，确认 `plugin.json` 位于 `<PluginId>` 目录内。更新时先移出旧版目录，再放入新版。
3. 启动已核对的 AE，在 **设置 → 插件** 核对插件版本和加载状态。可在宿主启动日志核对实际加载路径。

回退时关闭 AE，移出当前插件目录，按需放回兼容的旧版目录。也可在 **设置 → 插件** 禁用插件，重启后生效。AE Appearance 自带的「一键恢复 AE 原生界面」会立即撤销当前会话中的外观改动。

## 开发入口

- [项目进度、宿主基线与换设备接续](PROGRESS.md)
- [项目约定](AGENTS.md)
- [正式包的收尾安装规则](AGENTS.md#项目收尾与接续)
