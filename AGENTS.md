# UnionSetup 项目协作提示词

## 项目范围

- UnionSetup 是 RavenfieldCommunity 为 Steam 版 Ravenfield 维护的安装脚本仓库，负责定位游戏、安装 BepInEx、安装或更新插件，以及卸载相关组件。当前仓库采用 PowerShell 和 Bash 脚本交付，无独立构建流程，现有 `README` 为空。
- 默认用简体中文编写项目文档和协作说明。修改脚本交互文案时，保留入口原有的中文、英文或双语行为，以及既有的上游署名。

## 文件索引

| 文件 | 用途 |
| --- | --- |
| `corelib-utf8.appx` | Windows 共享 PowerShell 代码，包含 Steam VDF 解析、游戏目录定位、多语言输出及 BepInEx 安装逻辑。 |
| `get_havenm-utf8.zip`、`get_havenmcn-utf8.zip` | Windows HavenM 安装入口，分别对应通用版和国内版。 |
| `get_ravenmcn-utf8.zip`、`get_ravenmcn_d-utf8.zip` | Windows RavenM 国内版安装入口，分别对应安装文件版和直接安装版。 |
| `get_mlang-utf8.appx`、`get_rfextra-utf8.zip` | 分别安装 Ravenfield 社区简体中文组件和 RFExtra。 |
| `uninstall_bepinex-utf8.zip` | Windows BepInEx 及相关插件卸载入口。 |
| `get_ravenm_d-utf8.sh`、`get_ravenmcn_d-utf8.sh` | Bash 直接安装入口，分别面向 RavenM 国际版和国内版，包含原生运行及 Wine/Proton 分支。 |

## 修改项目时

- 根目录的 `.zip`、`.appx` 均是 UTF-8 编码的 PowerShell 文本源码，按文本读取和编辑。脚本内实际下载的插件 ZIP 是独立的安装产物。调整源码文件名、扩展名或发布路径前，查清调用脚本、站点静态入口和 GitHub Release 资产的引用关系。
- 从任务涉及的具体入口追踪实际执行路径。部分 Windows 入口运行时从站点或 Release 获取 `corelib`，修改本地文件后应分别确认本地代码和发布后的调用链。涉及下载时，核对对应版本、来源、文件名、校验值和解压目标，保留原有的区域分支和回退行为。
- 游戏目录定位应考虑 Steam 的其他库、带空格或中文的路径和已有安装。安装、更新和卸载相关改动应检查重复运行、下载失败、解压失败以及目标目录的实际写入或删除范围。

## 验证方式

- Windows 入口可显式按 UTF-8 读取，并用 PowerShell 的 `[System.Management.Automation.Language.Parser]::ParseInput()` 静态解析，无需执行安装或卸载。
- 对 Bash 入口使用 `bash -n` 检查语法，并确认 Unix 发布文件使用 LF。
- 涉及安装行为时，优先用隔离的目录和可控下载样本验证，再按改动范围验证真实平台。汇报时分别说明静态检查、安装流程验证和游戏内验证的实际结果。
