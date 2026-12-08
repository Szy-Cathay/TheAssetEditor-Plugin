# 项目进度

> **当前需要从源码构建 AssetEditor。** 上游尚未发布带外部文件夹插件加载器的官方 Release。使用 `donkeyProgramming/TheAssetEditor` 的 `master` 提交 `c63224676a92675812b85cc13dbc3a8c180d9319` 构建 AE `0.79.0`／`net10.0-windows`；上游未来发布带加载器的 Release 后再验证其兼容性。 [上游源码](https://github.com/donkeyProgramming/TheAssetEditor) · [官方 Release](https://github.com/donkeyProgramming/TheAssetEditor/releases)

## 插件索引

- [AE Appearance](#ae-appearance) 对应 `ae-appearance`，当前正式构建 `0.1.0`。

## AssetEditor 宿主基线

| AE 版本 | 源码分支 | 验证提交 | 目标框架 |
| --- | --- | --- | --- |
| `0.79.0` | `master` | `c63224676a92675812b85cc13dbc3a8c180d9319` | `net10.0-windows`，WPF |

官方 `v0.79` Release 对应标签提交 `4bde8101b20bdbbad268667020eaf1bd1d16e99d`，该标签的源码不含文件夹插件加载器。同为 `0.79.0` 的工作区构建使用上表较新的 `master` 基线。项目在 `.local/ae-host` 还原和构建。 `D:\Project\Szy-Cathay\TheAssetEditor` 作为只读资料。 [宿主构建、输入与校验](ae-appearance/TECHNICAL.md#依赖与本地重建)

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

正式包 `0.1.0` 已安装至 `%USERPROFILE%\AssetEditor\Plugins\ae-appearance\`（4 项文件与正式 ZIP 逐文件 SHA-256 一致），`test.1`–`test.16` 历史测试包已移入系统回收站，源码、文档与正式交付包已同步至公开 GitHub 仓库。下次启动源码构建的 AE 时可顺手在启动日志与 **设置 → 插件** 复核正式版 `0.1.0` 加载记录；待上游发布含外部文件夹插件加载器的正式 AE Release 后，按技术手册的升级清单复核兼容性。

### 接续入口

[用户说明](ae-appearance/README.md) · [宿主输入与重建命令](ae-appearance/TECHNICAL.md#依赖与本地重建) · [宿主升级检查](ae-appearance/TECHNICAL.md#asseteditor-升级后的适配步骤) · [正式包记录](ae-appearance/TECHNICAL.md#正式版-010-发布与验收记录)

## 换设备接续

1. 从本页插件索引找到对应入口，先核对宿主完整提交、目标框架和外部插件加载能力。
2. 在新机器准备工作区内的宿主副本、NuGet 缓存或在线包源、MonoGame 内容工具及 D3D11 环境。按手册重建宿主、插件、测试和 renderer。
3. 复用正式 ZIP 时先核对清单和两项 SHA-256。`.local/` 下的宿主输出和 QA 报告为本机产物，可从手册命令重建，实际验收路径和哈希以发布记录为准。 [重建与离屏验证](ae-appearance/TECHNICAL.md#依赖与本地重建)
