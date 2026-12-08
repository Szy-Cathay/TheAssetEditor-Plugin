[CmdletBinding()]
param(
    [string]$AeExePath,
    [ValidateSet('Debug', 'Release')]
    [string]$PluginConfiguration = 'Release'
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$pluginRoot = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
if ([string]::IsNullOrWhiteSpace($AeExePath)) {
    $AeExePath = Join-Path $pluginRoot '../.local/ae-host/AssetEditor/bin/Release/net10.0-windows/AssetEditor.exe'
}
$exe = (Get-Item -LiteralPath $AeExePath).FullName
$output = (Resolve-Path -LiteralPath (Join-Path $pluginRoot "src/Editors.Appearance/bin/$PluginConfiguration/net10.0-windows")).Path
$manifest = Get-Content -LiteralPath (Join-Path $output 'plugin.json') -Encoding UTF8 -Raw | ConvertFrom-Json
if ($manifest.id -cne 'ae-appearance' -or $manifest.entryAssembly -cne 'Editors.Appearance.dll' -or
    !(Test-Path -LiteralPath (Join-Path $output 'Editors.Appearance.dll') -PathType Leaf)) {
    throw "No verified ae-appearance build was found in $output."
}

$start = [Diagnostics.ProcessStartInfo]::new()
$start.FileName = $exe
$start.WorkingDirectory = Split-Path -Parent $exe
$start.UseShellExecute = $false
$start.EnvironmentVariables['ASSETEDITOR_PLUGIN_PATHS'] = $output
$child = [Diagnostics.Process]::Start($start)
[pscustomobject]@{
    ProcessId = $child.Id
    Host = $exe
    PluginPath = $output
    PluginVersion = $manifest.version
}
