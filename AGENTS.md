# TheAssetEditor-Plugin 项目约定

- 每个外部文件夹插件以 `<PluginId>/` 为独立子目录。源码、测试、构建脚本和译文放在 `src/`，手动安装包放在 `packages/`，插件专用原件和回退材料放在 `backups/`。测试包放在 `packages/test/`，打包暂存放在 `packages/_staging/`。
- 开发与测试阶段默认只在项目内构建、打包和验证，严禁自动向 `%USERPROFILE%\AssetEditor\Plugins\` 安装、覆盖或修改插件。开发加载时，仅在本次启动的进程环境中设置 `ASSETEDITOR_PLUGIN_PATHS`，指向项目内含 `plugin.json` 的产物目录。

## 文档入口

- 接手任务、查询进度或验收、准备收尾时，先从 [插件索引](PROGRESS.md#插件索引) 查对应条目，再按条目中的链接查详细验收、重建命令和版本适配步骤。
- 换设备时，先查 [换设备接续](PROGRESS.md#换设备接续)，再核对对应插件的宿主基线、本地输入和校验值。查询插件功能、适用版本、安装和回退时，从 [插件说明索引](README.md#插件索引) 进入。

## AssetEditor 宿主基线与源码仓库

- 本机 AE 源码克隆位于 `D:\Project\Szy-Cathay\TheAssetEditor`，上游为 [donkeyProgramming/TheAssetEditor](https://github.com/donkeyProgramming/TheAssetEditor)。本机克隆始终默认只读，未经用户明确授权不得修改或切换分支。
- 外部插件依赖 AE 源码。工程通过同一项可覆盖的宿主根路径配置，引用所需的 `Shared.Core`、`Shared.Ui`、`GameWorld.Core`、`Editors.Shared.Core` 等工程，并导入同一份源码中的 `Editors/Plugin.props`。
- 在 [AssetEditor 宿主基线](PROGRESS.md#asseteditor-宿主基线) 记录来源、完整 commit、`AssetEditor.csproj` 版本和目标框架。同一提交共用一条基线，各插件记录实际构建和验收所用的基线。使用独立发布的宿主包做验收时，在技术文档记录下载来源和 SHA-256。
- AE 升级后按目标 commit 检查接口、重建并验证插件。兼容范围以实际验证为准。

## 插件构建与交付

- 插件项目命名为 `Editors.<Name>`，沿用项目名生成的 `AssemblyName`。测试项目命名为 `Test.<Name>`。确定短 kebab-case 的 `PluginId` 后保持固定，并与 `PluginInfo.Id` 一致。AE 按此 ID 存储插件设置。
- 目标框架和 WPF 配置跟随宿主基线。把 `Language_En.json`、`Language_Cn.json`、`Language_Fr.json` 放在插件工程旁，保持三份文件的键一致。在插件工程或本仓库的构建属性中嵌入资源，使用 `LogicalName="%(Filename)%(Extension)"`。
- 在外部插件工程导入 `Editors/Plugin.props` 前显式设置 `AssetEditorBuiltInPlugin=false` 和 `CopyToDevPlugins=false`。构建和测试前核对还原、编译和复制的实际写入路径。需要写入 AE 引用工程时，使用项目内隔离的同基线源码副本或已验证的输出重定向。
- 交付可手动安装的 ZIP，每个 ZIP 只含一个顶层 `<PluginId>/`。核对入口 DLL、`.deps.json`、构建生成的 `.pdb`、所需私有依赖、运行资源及许可，以及自动生成的 `plugin.json`。回读清单中的 `id`、`name`、`version`、`assetEditorVersion`、`entryAssembly` 和 `dependsOn`。宿主提供的程序集由 AE 加载，依赖的其他插件按 `dependsOn` 单独安装。
- 手动安装、更新和回退遵循 [安装与回退](README.md#安装与回退)。实机验收记录实际加载的插件路径、版本、依赖状态和主要功能结果。

## 项目收尾与接续

- 以本次涉及的插件为收尾范围，按验收结果定稿并回读交付包。
- 测试包转正时，从已通过验收的源码和宿主基线以正式 `Version` 重建。核对 ZIP 文件名、`plugin.json.version` 和插件程序集版本标识均已去掉 `test` 后缀。回读正式包，实机复核时核对启动日志。验收记录保留实测的完整测试构建号，并另记正式包复核结果。
- 插件完成开发、通过验收并定稿正式包后，收尾阶段允许将经核对的正式插件目录自动安装或更新到 `%USERPROFILE%\AssetEditor\Plugins\<PluginId>\`。操作前确认 AE 已关闭，按需保留旧版回退材料。安装后核对已安装文件与正式包一致。用户另有指定时，以用户指定为准。
- 清理前核对实际路径和旧包用途，保留重建与回退所需材料。经授权可清理的文件移入原盘回收站并核对可恢复性。
- 每次收尾更新 [PROGRESS.md](PROGRESS.md) 中本次涉及的插件。每个插件单独一节，依次写「进度」「验收结论」「待办」「接续入口」。验收结论注明构建与验证范围，接续入口链接技术文档中的本地输入、校验值、重建命令和适配步骤。新增插件时更新两份根索引，收尾时复核链接。
- 根目录 `README.md` 作为插件说明索引。子项目 `README.md` 放功能、用法、适用版本、依赖、下载、安装与回退，并保留 `TECHNICAL.md` 的入口。
- 收尾同步前核对目标 GitHub 仓库、分支和同步清单。同步接续所需的源码、构建脚本、文档及经核对的正式交付物。AE 源码副本、宿主原件、本机配置、缓存和回退材料留在本地。技术文档记录换设备后所需输入的获取方式和可用校验值。

### 收尾时的技术文档

每次收尾维护对应插件的 `TECHNICAL.md`，依次记录。

1. **最终需求与实现**
2. **技术路线**
3. **改动位置与行为**
4. **依赖与本地重建**
5. **AssetEditor 升级后的适配步骤**

最后记录正式包的内部版本、目标宿主版本与 commit、SHA-256 和接续入口。标明静态核查、离线验证和实机验收各自对应的构建。正式包重建后复核文档中的版本、路径、命令和校验值。
