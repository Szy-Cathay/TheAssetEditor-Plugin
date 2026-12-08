# AE Appearance `0.1.0`

**中文** | [English](README.en.md)

AE Appearance 为 AssetEditor 提供深色、浅色和跟随 AE 三种配色预设。通过 **视图 → 外观…** 实时预览五种强调色、三档密度和 90%–125% 的字号。保存后下次启动会恢复设置，取消会回到打开面板时的外观。

> [!IMPORTANT]
> **当前需要源码构建的 AssetEditor。** 上游尚未发布支持外部文件夹插件的官方 Release。本版验证使用 [`donkeyProgramming/TheAssetEditor`](https://github.com/donkeyProgramming/TheAssetEditor) 的 `master` 源码提交 `c63224676a92675812b85cc13dbc3a8c180d9319`，`AssetEditor.csproj` 为 `0.79.0`，目标为 `net10.0-windows`。未来官方 Release 加入该加载器后，请按兼容性记录使用对应版本。 · [官方 Releases](https://github.com/donkeyProgramming/TheAssetEditor/releases)

## 覆盖范围

| 区域 | 使用体验 |
| --- | --- |
| 主窗口 | 32 DIP 标题栏、24 DIP 状态栏、圆角 Pack 文件浏览区和连续的活动标签强调框。保留拖动、关闭、中键及右键操作。 |
| Kitbasher | 扁平单色工具带、独立场景大纲、网格／材质／动画标签和单行折叠播放栏。贴图路径仍可编辑，悬停可读完整路径。 |
| Batch 1 动画编辑器 | Super View、关键帧、骑乘动画、动画迁移和骨骼编辑器使用共用卡片与动画栏。保留 META 属性、骨骼选择、时间线与原生播放动作。 |
| Batch 2 可视化编辑器 | BMD、CSC、VFX、贴图预览及 TWUI 的画布和侧栏分区。BMD／CSC 使用左侧工具轨，CSC 保留舷窗和时间轴，贴图预览保留通道与透明背景。TWUI 入口取决于宿主的调试注册。 |
| Batch 3A 文档编辑器 | 文本与引用它的动画包、元数据、音频编辑器与浏览器、战役动画集、音乐项目与脚本、动画批量导出器。统一工具栏、列表、表格、代码区、音频传输区和导出操作区。 |
| Batch 3B 独立窗口 | 设置的「常规／插件」两页、Kitbasher 保存、导入导出、网格适配、重绑与骨骼映射、Pack 浏览与保存、新建 Pack、文本输入、列表选择、摄影棚、Pin Tool、渲染设置和新建元数据条目。 |

卡片以 7 DIP 透明分隔槽相隔，悬停和拖动时沿边缘显示月牙渐细与渐隐高亮。鼠标使用底色与图标反馈，键盘导航显示焦点环，输入校验沿用宿主规则。点击 **一键恢复 AE 原生界面** 会即时还原当前界面，宿主允许写入设置时也会保存停用状态。

## 下载、安装与回退

本版依赖随宿主提供，插件清单的 `dependsOn` 为空。

- **GitHub Release 下载**：[AE Appearance `0.1.0`](https://github.com/Szy-Cathay/TheAssetEditor-Plugin/releases/tag/ae-appearance-v0.1.0)
- **仓库内正式包**：[ae-appearance-0.1.0.zip](packages/ae-appearance-0.1.0.zip)（SHA-256：`cb5488df921d4182984e99fd98c737ac433493e1d240cafa34a68e2624f8b0f3`）

1. 按技术手册构建上文指定的 AE 宿主，关闭所有使用该插件的 AE 会话。 [宿主构建](TECHNICAL.md#依赖与本地重建)
2. 更新时先备份并移出旧的 `ae-appearance` 目录。解压 ZIP，确认 `%USERPROFILE%\AssetEditor\Plugins\ae-appearance\plugin.json` 与 `Editors.Appearance.dll` 同级。
3. 启动已核对的宿主，在 **设置 → 插件** 确认 `AE Appearance` `0.1.0` 已加载，再打开 **视图 → 外观…**。

回退时先关闭 AE，把当前目录移出插件扫描路径，再恢复与宿主兼容的备份。也可在宿主「插件」页禁用 AE Appearance 并重启。 [项目安装与回退](../README.md#安装与回退)

开发者可通过 `launch-dev-ae.ps1` 从工作区内加载编译输出。正式包校验值、验收范围、构建和升级步骤均在技术手册中。 [技术手册](TECHNICAL.md) · [发布与验收](TECHNICAL.md#正式版-010-发布与验收记录)
