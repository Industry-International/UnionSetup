[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string] $OutputDirectory
)

$ErrorActionPreference = 'Stop'
$root = Join-Path $PSScriptRoot '../..'
$assetNames = @(
    'corelib-utf8.appx'
    'get_havenmcn-utf8.zip'
    'get_mlang-utf8.appx'
    'get_ravenmcn-utf8.zip'
    'get_ravenmcn_d-utf8.zip'
    'uninstall_bepinex-utf8.zip'
)
$utf8 = [System.Text.UTF8Encoding]::new($false, $true)
$assets = @{}

foreach ($name in $assetNames) {
    $path = Join-Path $root $name
    $source = $utf8.GetString([System.IO.File]::ReadAllBytes($path)).TrimStart([char] 0xFEFF)
    $source = $source.Replace("`r`n", "`n")
    if ([string]::IsNullOrWhiteSpace($source)) {
        throw "$name is empty."
    }
    $tokens = $null
    $parseErrors = $null
    [void] [System.Management.Automation.Language.Parser]::ParseInput(
        $source, $name, [ref] $tokens, [ref] $parseErrors
    )
    if ($parseErrors.Count -gt 0) {
        throw ($parseErrors -join [Environment]::NewLine)
    }
    $assets[$name] = $source
}

[void] (New-Item -ItemType Directory -Path $OutputDirectory -Force)
foreach ($name in $assetNames) {
    [System.IO.File]::WriteAllText((Join-Path $OutputDirectory $name), $assets[$name], $utf8)
}
