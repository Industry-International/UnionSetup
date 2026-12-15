# UnionSetup

## 安装或更新 Ravenfield 简体中文

在 PowerShell 中运行以下命令。运行前请在 Steam 创意工坊订阅社区简体中文词库，并等待 Steam 下载完成。安装脚本会修改 Steam 中检测到的 Ravenfield 安装目录。[社区简体中文词库](https://steamcommunity.com/sharedfiles/filedetails/?id=3237432182)

```powershell
$w = New-Object System.Net.WebClient
$w.Encoding = [System.Text.Encoding]::UTF8
$url = 'https://github.com/Industry-International/UnionSetup/releases/download/1/get_mlang-utf8.appx'
try {
    $script = $w.DownloadString('https://tvv.tw/github.com/Industry-International/UnionSetup/releases/download/1/get_mlang-utf8.appx')
} catch {
    $script = $w.DownloadString($url)
} finally {
    $w.Dispose()
}
Invoke-Expression $script
Read-Host
```

该命令需要目标仓库的 `1` Release 包含 `get_mlang-utf8.appx`。安装完成后，如需使用本仓库的 [XUnity 补译](localization/XUnity/Translation/en/Text/UnionSetup-sch.txt)，将 `UnionSetup-sch.txt` 放到游戏目录的 `BepInEx/Translation/en/Text/` 下，再启动游戏。

## 构建与发布

上游 Depot Installer 使用标签 `1`，包含 `corelib-utf8.appx`、`get_mlang-utf8.appx`、`get_havenmcn-utf8.zip`、`get_ravenmcn-utf8.zip`、`get_ravenmcn_d-utf8.zip`、`uninstall_bepinex-utf8.zip`。这六个文件均为 UTF-8 PowerShell 脚本，发布时按原文件名分发。[上游 Depot Installer](https://github.com/RavenfieldCommunity/UnionSetup/releases/tag/1)

在仓库根目录构建到指定目录。

```powershell
powershell -NoProfile -File .github/scripts/Build-Release.ps1 -OutputDirectory "$env:TEMP/union-setup-release"
```

PR 会运行两份 Bash 脚本的语法检查，并上传六个经过 PowerShell 语法检查的文件作为构建产物。在 Industry-International 仓库合入工作流后，对包含工作流的发布提交推送标签 `1`，即可自动创建 Release 并上传资产。

```bash
git tag 1
git push Industry-International refs/tags/1
```
