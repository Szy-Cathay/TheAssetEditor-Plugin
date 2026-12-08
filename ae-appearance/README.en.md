# AE Appearance `0.1.0`

[中文](README.md) | **English**

AE Appearance brings Slate Dark, Paper Light, and Follow AE theme presets to AssetEditor. Open **View → Appearance…** to live-preview 5 accent colors, 3 density levels, and 90%–125% font scaling. Saving persists your settings across restarts; canceling reverts to the appearance active when the dialog opened.

> [!IMPORTANT]
> **Source-built AssetEditor required for now.** Upstream AssetEditor has not yet shipped an official Release build with the external folder plugin loader. This `0.1.0` build was built and verified against [`donkeyProgramming/TheAssetEditor`](https://github.com/donkeyProgramming/TheAssetEditor) `master` commit `c63224676a92675812b85cc13dbc3a8c180d9319` (`AssetEditor.csproj` `0.79.0`, `net10.0-windows`). Once an official Release with external folder plugin support ships, check the compatibility notes before upgrading. · [Upstream Releases](https://github.com/donkeyProgramming/TheAssetEditor/releases)

## Coverage

| Area | Highlights |
| --- | --- |
| MainWindow | 32 DIP custom titlebar, 24 DIP status bar, rounded Pack File Explorer, and seamless active-tab workspace accent frame preserving drag, close, middle-click, and context menus. |
| Kitbasher | Flat monochrome tool bands, unified Scene Outliner card, Mesh / Material / Animation (and Weight) inspector tabs, and a compact collapsible animation bar with editable texture paths and full-path tooltips. |
| Batch 1 Animation Editors | Super View, Keyframe Editor, Rider Animation Editor, Animation Retarget Tool, and Skeleton Editor share floating rounded cards, workflow-focused tabs, clean META attributes, and a unified animation bar. |
| Batch 2 Visual & 3D Editors | BMD, CSC, VFX, Texture Preview, and TWUI with floating rounded cards, Kitbasher-aligned flat monochrome top toolbars, 39 DIP left vertical tool rails for BMD/CSC (preserving CSC's 242×258 Porthole & timeline), and 5-channel Texture Preview. (TWUI editor registration is debug-only in upstream AE.) |
| Batch 3A Document, Audio & Music Editors | Text / XML / VariantMesh Editor (standalone & embedded), Animation Pack Editor, Meta Editor, Audio Editor & Audio Explorer (with compact menus & waveform transport bar), Campaign Animation Set Editor, Music Project & Music Script Viewer, and Animation Batch Exporter. |
| Batch 3B Standalone Dialogs | Settings (General & Plugins tabs), Kitbasher Save Dialog, Import & Export Dialogs, MeshFitter / ReRigging / BoneMapping Windows, Pack File Browser / Save / New Pack, Text Input, Selection List, Photo Studio, Pin Tool, Render Settings, and New MetaData Entry. |

Floating cards are separated by 7 DIP transparent resize gutters whose hover/drag highlight tapers smoothly in both thickness and opacity along the rounded corners. Mouse interaction uses subtle surface/icon feedback while keyboard navigation displays a crisp focus ring; native host validation remains intact. Clicking **Restore Native AssetEditor UI** immediately reverts the current session and saves the disabled state when allowed by the host.

## Download, Install & Rollback

All runtime dependencies are provided by the host (`dependsOn: []`).

- **GitHub Release**: [AE Appearance `0.1.0`](https://github.com/Szy-Cathay/TheAssetEditor-Plugin/releases/tag/ae-appearance-v0.1.0)
- **Release ZIP in Repo**: [ae-appearance-0.1.0.zip](packages/ae-appearance-0.1.0.zip) (SHA-256: `cb5488df921d4182984e99fd98c737ac433493e1d240cafa34a68e2624f8b0f3`)

1. Build AssetEditor from the verified upstream commit above (see [Local Rebuild Guide (ZH)](TECHNICAL.md#依赖与本地重建)), then close any running AssetEditor instances.
2. When updating, back up and remove any older `ae-appearance` folder first. Extract the ZIP so `%USERPROFILE%\AssetEditor\Plugins\ae-appearance\plugin.json` sits beside `Editors.Appearance.dll`.
3. Launch your verified AssetEditor build, confirm `AE Appearance` `0.1.0` is loaded in **Settings → Plugins**, and open **View → Appearance…**.

To roll back, close AssetEditor and move the `ae-appearance` folder out of `%USERPROFILE%\AssetEditor\Plugins\` (or disable it in **Settings → Plugins** and restart). See [Repository Installation & Rollback](../README.en.md#installation--rollback).

Developers can load workspace builds via `src/scripts/launch-dev-ae.ps1` without touching `%USERPROFILE%\AssetEditor\Plugins\`. Full architecture, checksums, verification scope, and AE upgrade steps are documented in [TECHNICAL.md (ZH)](TECHNICAL.md).
