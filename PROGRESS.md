# 项目进度

> **按插件选择 AssetEditor 源码基线。** AE Appearance 使用含外部文件夹插件加载器的上游提交，Blender Controls 的 Phase 1 测试包依赖 PR 1 的导航接口。两个已验收宿主都显示 `0.79.0`，请按下表的完整提交区分。 [上游源码](https://github.com/donkeyProgramming/TheAssetEditor) · [官方 Release](https://github.com/donkeyProgramming/TheAssetEditor/releases)

## 插件索引

- [AE Appearance / BetterUI](#ae-appearance) 已更名为 **BetterUI**（`better-ui`）并迁移至独立公开仓库 [Szy-Cathay/TheAssetEditor-Plugin-BetterUI](https://github.com/Szy-Cathay/TheAssetEditor-Plugin-BetterUI)，已发布 `v0.1.1` 并提交官方插件市场 [PR #3](https://github.com/TheAssetEditorGroup/TheAssetEditor-Plugins/pull/3)；本仓库保留 `ae-appearance` `0.1.0` 历史存档。
- [Blender Controls / Blender 式操作](#ae-blender-controls) 对应 `ae-blender-controls`，Phase 1 测试包 `0.1.0-test.3` 已验收。

## AssetEditor 宿主基线

| 插件 | AE 版本 | 源码分支 | 验证提交 | 目标框架 |
| --- | --- | --- | --- | --- |
| AE Appearance | `0.79.0` | `master` | `c63224676a92675812b85cc13dbc3a8c180d9319` | `net10.0-windows`，WPF |
| Blender Controls Phase 1 | `0.79.0` | `codex/viewport-navigation-extension` | PR 1 `839a5ab1395e7e07f537f5882e3f25dc150f123c`，基于上游 `7a2d8056a60e6cc7c35b9db5896d3c112b140677` | `net10.0-windows`，WPF |

官方 `v0.79` Release 对应标签提交 `4bde8101b20bdbbad268667020eaf1bd1d16e99d`，该标签的源码尚未包含文件夹插件加载器。AE Appearance 在 `.local/ae-host` 还原并构建上表的 `master` 基线。Blender Controls 使用 PR 1 的预编译 Release 宿主。 `D:\Project\Szy-Cathay\TheAssetEditor` 作为只读输入。 [AE Appearance 重建](ae-appearance/TECHNICAL.md#依赖与本地重建) · [Blender Controls 重建](ae-blender-controls/TECHNICAL.md#依赖与本地重建)

## AE Appearance

### 进度

正式 `0.1.0` 已在项目内完成重建、验包及正式 DLL 离屏验证。覆盖主窗、Kitbasher、五个动画工具、五个可视化工具、九个文档／音频／音乐编辑器，以及设置和常用独立窗口。正式版从用户验收的 `0.1.0-test.16` 重建，源码唯一差异为工程版本。 [正式 ZIP](ae-appearance/packages/ae-appearance-0.1.0.zip) · [使用说明](ae-appearance/README.md)

### 验收结论

| 实机构建 | 用户通过的范围 |
| --- | --- |
| `0.1.0-test.9` | MainWindow 与 Kitbasher。 |
| `0.1.0-test.11` | Batch 1 五个动画编辑器及共用侧栏和播放区。 |
| `0.1.0-test.14` | Batch 2 编辑器、工作区圆角槽、工具带与贴图打开路径。 |
| `0.1.0-test.16` | 两项 Batch 3A 修整及 Batch 3B 设置窗口与常用对话框；批准转正式版。 |

- 正式包清单回读为 `ae-appearance`、`AE Appearance`、`0.1.0`、宿主 `0.79.0`、入口 `Editors.Appearance.dll`、依赖 `[]`。ZIP SHA-256 为 `cb5488df921d4182984e99fd98c737ac433493e1d240cafa34a68e2624f8b0f3`，编译及包内 DLL SHA-256 为 `e997fa3af5e282193a4ff9d39964d87d0c663ff3c8e10ec704197657ada09d6a`。
- 正式 DLL 的 Showcase 和 Batch 3B 合计 46 张 1600×900 整窗图、14 张特写，两者的 `LayoutAudit`、`PaletteAudit`、运行时和停用恢复检查均为零问题。QA 路径与报告哈希记录在技术手册。 [正式发布与验收](ae-appearance/TECHNICAL.md#正式版-010-发布与验收记录)

- 正式 `0.1.0` 全量 `dotnet test` 串行通过 **81/81**，失败 0、跳过 0。报告位于 `.local/appearance-qa/formal-0.1.0/0.1.0-verified.trx`。

### 待办

正式包 `0.1.0` 已安装至 `%USERPROFILE%\AssetEditor\Plugins\ae-appearance\`（4 项文件与正式 ZIP 逐文件 SHA-256 一致），`test.1`–`test.16` 历史测试包已移入系统回收站，源码、文档与正式交付包已同步至公开 GitHub 仓库。后续维护已迁移至基于官方模板的新独立仓库 [Szy-Cathay/TheAssetEditor-Plugin-BetterUI](https://github.com/Szy-Cathay/TheAssetEditor-Plugin-BetterUI)（本地 `D:\Project\Szy-Cathay\TheAssetEditor-Plugin-BetterUI`，插件名 `BetterUI`、ID `better-ui`、程序集 `BetterUI.dll`、MIT 协议），已由 GitHub Actions 自动发布 [v0.1.1](https://github.com/Szy-Cathay/TheAssetEditor-Plugin-BetterUI/releases/tag/v0.1.1)（ZIP SHA-256 `1dfdc19bce229ce1920ef8533979ad760c5a3073fe377b8a992059d12069bad7`）并向官方插件市场提交 [PR #3](https://github.com/TheAssetEditorGroup/TheAssetEditor-Plugins/pull/3)，待 CR 批准运行检查并合并。本仓库仅保留 `0.1.0` 历史归档与回退材料。

### 接续入口

[用户说明](ae-appearance/README.md) · [宿主输入与重建命令](ae-appearance/TECHNICAL.md#依赖与本地重建) · [宿主升级检查](ae-appearance/TECHNICAL.md#asseteditor-升级后的适配步骤) · [正式包记录](ae-appearance/TECHNICAL.md#正式版-010-发布与验收记录)

## ae-blender-controls

### 进度

Phase 1 已完成，覆盖 Kitbash 视口的 AECN 式导航和实时开关。PR 1 已提交给 CR 审阅。当前交付物为 `packages/test/ae-blender-controls-0.1.0-test.3.zip`（相对于插件目录），ZIP SHA-256 为 `a73da2dc8c6633e9b637bc71a25fb01246d1bf820137a6f78fd0d1180d8d1b7f`。 [插件说明](ae-blender-controls/README.md) · [测试包记录](ae-blender-controls/TECHNICAL.md#phase-1-验收记录)

### 验收结论

- **静态核查**已回读 `0.1.0-test.3` 的 ZIP、清单和入口 DLL 产品版本，核对包内四个文件与 Release 输出逐项一致。
- **离线验证**插件 Release 编译 0 警告、0 错误，45 项插件单元测试全部通过。PR 1 宿主 Release 构建的 5 个核心测试套件共 1,529 项全部通过。
- **用户实机复测**PR 1 宿主配合 `0.1.0-test.3` 全部通过。核对了 `Ctrl+中键` 向上拉近、向下拉远，右上角轴球轻点即可完成视角过渡，设置弹窗跟随 AE 主题色，即时切回原生导航时画面不突跳，以及新视口采用 AECN 开场视角。 [分项验收](ae-blender-controls/TECHNICAL.md#phase-1-验收记录)

### 待办

1. 跟踪 PR 1 的 CI 与 CR 审阅意见。
2. PR 1 合并后推进 PR 2 的 Kitbash 交互扩展接口和插件 Phase 2，覆盖 `G/R/S`、轴向锁定、数值输入、圈选、边选择及 `Tab` 模式切换。
3. 两阶段完成后，按合并后的官方宿主基线转正重建、验包并发布。

### 接续入口

[宿主输入与重建命令](ae-blender-controls/TECHNICAL.md#依赖与本地重建) · [宿主升级后的适配](ae-blender-controls/TECHNICAL.md#asseteditor-升级后的适配步骤) · [验收版本与校验值](ae-blender-controls/TECHNICAL.md#phase-1-验收记录) · [Phase 2 接续](ae-blender-controls/TECHNICAL.md#phase-2-接续入口)

## 换设备接续

1. 从本页插件索引找到对应入口，先核对宿主完整提交、目标框架和外部插件加载能力。
2. 在新机器准备对应宿主源码或已验证的 Release DLL、NuGet 缓存或包源，以及所需的 MonoGame 工具和 D3D11 环境。按各插件手册恢复构建和验证。 [AE Appearance](ae-appearance/TECHNICAL.md#依赖与本地重建) · [Blender Controls](ae-blender-controls/TECHNICAL.md#依赖与本地重建)
3. 复用 ZIP 前核对清单和对应 SHA-256。`.local/` 与插件 `.build/` 内的宿主输出和 QA 数据为本机产物，验收版本、路径和哈希以各插件的记录为准。
