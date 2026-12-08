# TheAssetEditor-Plugin

[中文](README.md) | **English**

External folder plugins developed and maintained for [TheAssetEditor](https://github.com/donkeyProgramming/TheAssetEditor).

> [!IMPORTANT]
> **Source-built AssetEditor host required for now.** Upstream AssetEditor has not yet shipped an official Release build with external folder plugin support. Please build AssetEditor `0.79.0` (`net10.0-windows`) from [`donkeyProgramming/TheAssetEditor`](https://github.com/donkeyProgramming/TheAssetEditor) `master` commit `c63224676a92675812b85cc13dbc3a8c180d9319`. Once an official Release with the external folder plugin loader is published, check each plugin's compatibility notes before installing. · [Upstream Releases](https://github.com/donkeyProgramming/TheAssetEditor/releases)

## Plugins

- **BetterUI `0.1.1` (formerly AE Appearance — migrated to its standalone repository & submitted to the official plugin list)**: Reversible modern WPF appearance plugin for AssetEditor featuring Charcoal Dark, Paper Light, and Follow AE presets, 5 accent colors, 3 density levels, and font scaling across MainWindow, Kitbasher, animation, 3D/visual, document/audio/music editors, and common standalone dialogs — with live preview and one-click restore to the native UI.
  - **Standalone Repository (Recommended)**: [Szy-Cathay/TheAssetEditor-Plugin-BetterUI](https://github.com/Szy-Cathay/TheAssetEditor-Plugin-BetterUI) · [Latest Release `v0.1.1`](https://github.com/Szy-Cathay/TheAssetEditor-Plugin-BetterUI/releases/tag/v0.1.1) · [Official Plugin List PR #3](https://github.com/TheAssetEditorGroup/TheAssetEditor-Plugins/pull/3)
  - Legacy Archive (`AE Appearance 0.1.0`): [English README](ae-appearance/README.en.md) · [中文说明](ae-appearance/README.md) · [Technical Handbook (ZH)](ae-appearance/TECHNICAL.md) · [Legacy GitHub Release](https://github.com/Szy-Cathay/TheAssetEditor-Plugin/releases/tag/ae-appearance-v0.1.0) · [Legacy ZIP in Repo](ae-appearance/packages/ae-appearance-0.1.0.zip)

## Installation & Rollback

1. Verify that your AssetEditor build comes from the compatible host commit listed in the plugin README, check dependencies, and close AssetEditor.
2. Download the release ZIP from [GitHub Releases](https://github.com/Szy-Cathay/TheAssetEditor-Plugin/releases) (or `packages/` in this repository) and extract its `<PluginId>/` folder into `%USERPROFILE%\AssetEditor\Plugins\`, ensuring `plugin.json` sits directly inside `<PluginId>/`. When updating, remove the old plugin folder first before copying in the new one.
3. Launch AssetEditor and check **Settings → Plugins** to verify the plugin version and loaded status (you can also confirm the exact loaded path in AssetEditor's startup log).

To roll back, close AssetEditor, move the plugin folder out of `%USERPROFILE%\AssetEditor\Plugins\`, and restore a compatible previous version if needed — or disable the plugin in **Settings → Plugins** and restart. For AE Appearance, clicking **Restore Native AssetEditor UI** reverts the active session immediately without restarting.

## Development & Maintenance

- [Project Progress, Host Baseline & Cross-Machine Handoff (ZH)](PROGRESS.md)
- [Project Conventions (ZH)](AGENTS.md)
