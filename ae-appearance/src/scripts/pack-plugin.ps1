[CmdletBinding()]
param(
    [ValidateSet('Debug', 'Release')]
    [string]$Configuration = 'Release',
    [switch]$Formal,
    [switch]$NoRestore,
    [string]$AssetEditorRoot = $env:AssetEditorRoot
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$pluginId = 'ae-appearance'
$entryAssembly = 'Editors.Appearance.dll'
$pluginRoot = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
$workspace = (Resolve-Path -LiteralPath (Join-Path $pluginRoot '..')).Path
$project = Join-Path $pluginRoot 'src/Editors.Appearance/Editors.Appearance.csproj'

if ([string]::IsNullOrWhiteSpace($AssetEditorRoot)) {
    $AssetEditorRoot = Join-Path $workspace '.local/ae-host'
}
$hostRoot = (Resolve-Path -LiteralPath $AssetEditorRoot).Path
$workspacePrefix = $workspace.TrimEnd('\') + '\'
if (!$hostRoot.StartsWith($workspacePrefix, [StringComparison]::OrdinalIgnoreCase)) {
    throw 'Use a prepared host copy inside the plugin workspace when packaging.'
}

function Assert-LocalDirectory([string]$Path) {
    $fullPath = [IO.Path]::GetFullPath($Path)
    if (!$fullPath.StartsWith($workspacePrefix, [StringComparison]::OrdinalIgnoreCase)) {
        throw "The path is outside the plugin workspace: $fullPath"
    }
    for ($dir = [IO.DirectoryInfo]::new($fullPath); $null -ne $dir -and $dir.FullName -ne $workspace; $dir = $dir.Parent) {
        if ($dir.Exists -and ($dir.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
            throw "The path passes through a reparse point: $($dir.FullName)"
        }
    }
}

Assert-LocalDirectory $hostRoot
Assert-LocalDirectory (Split-Path -Parent $project)
foreach ($outputDirectory in @('obj', 'bin')) {
    Assert-LocalDirectory (Join-Path (Split-Path -Parent $project) $outputDirectory)
}
$hostProject = Join-Path $hostRoot 'AssetEditor/AssetEditor.csproj'
$hostVersion = ([xml](Get-Content -LiteralPath $hostProject -Raw)).SelectSingleNode('/Project/PropertyGroup/Version').InnerText
$version = ([xml](Get-Content -LiteralPath $project -Raw)).SelectSingleNode('/Project/PropertyGroup/Version').InnerText
if ($Formal) {
    $version = $version -replace '-test\.[0-9]+$', ''
    if ($version -notmatch '^\d+\.\d+\.\d+$') {
        throw "Expected a formal semantic version after removing the test suffix: $version"
    }
} elseif ($version -notmatch '^\d+\.\d+\.\d+-test\.[0-9]+$') {
    throw "Expected a test version in the project: $version"
}

$packages = Join-Path $pluginRoot 'packages'
$staging = Join-Path $packages '_staging'
$destinationDirectory = if ($Formal) { $packages } else { Join-Path $packages 'test' }
Assert-LocalDirectory $destinationDirectory
Assert-LocalDirectory $staging
[IO.Directory]::CreateDirectory($staging) | Out-Null
[IO.Directory]::CreateDirectory($destinationDirectory) | Out-Null

$buildArgs = @('build', $project, '-c', $Configuration, '--no-dependencies', "-p:AssetEditorRoot=$hostRoot", "-p:Version=$version")
$output = Join-Path (Split-Path -Parent $project) "bin/$Configuration/net10.0-windows"
if ($Formal) {
    $formalOutput = Join-Path $staging "formal/$Configuration"
    Assert-LocalDirectory $formalOutput
    $buildArgs += "-p:AppearancePackageOutput=$formalOutput"
    $output = Join-Path $formalOutput 'net10.0-windows'
}
Assert-LocalDirectory $output
if ($NoRestore) {
    $buildArgs += '--no-restore'
}
& dotnet @buildArgs
if ($LASTEXITCODE -ne 0) { throw "Plugin build failed with exit code $LASTEXITCODE." }

$expected = @('plugin.json', $entryAssembly, 'Editors.Appearance.deps.json', 'Editors.Appearance.pdb')
foreach ($name in $expected) {
    $item = Get-Item -LiteralPath (Join-Path $output $name)
    if ($item.PSIsContainer -or $item.Length -eq 0 -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
        throw "Invalid plugin output file: $($item.FullName)"
    }
}
$dlls = @(Get-ChildItem -LiteralPath $output -File -Filter '*.dll')
if ($dlls.Count -ne 1 -or $dlls[0].Name -cne $entryAssembly) {
    throw "Unexpected assemblies in plugin output: $($dlls.Name -join ', ')"
}
$productVersion = [Diagnostics.FileVersionInfo]::GetVersionInfo((Join-Path $output $entryAssembly)).ProductVersion
if (($productVersion -split '\+', 2)[0] -cne $version) {
    throw "The assembly product version '$productVersion' does not match '$version'."
}

function Confirm-Manifest([string]$Json) {
    $manifest = ConvertFrom-Json -InputObject $Json
    $fields = @{ id = $pluginId; name = 'AE Appearance'; version = $version; assetEditorVersion = $hostVersion; entryAssembly = $entryAssembly }
    foreach ($key in $fields.Keys) {
        if ($manifest.$key -cne $fields[$key]) { throw "Unexpected manifest value for $key." }
    }
    if ($manifest.dependsOn -isnot [Array] -or $manifest.dependsOn.Count -ne 0) {
        throw 'Expected an empty dependsOn array.'
    }
}

Confirm-Manifest (Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $output 'plugin.json'))
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$destination = Join-Path $destinationDirectory "$pluginId-$version.zip"
$existing = Get-Item -LiteralPath $destination -ErrorAction SilentlyContinue
if ($existing -and ($existing.PSIsContainer -or ($existing.Attributes -band [IO.FileAttributes]::ReparsePoint))) {
    throw "Unexpected ZIP destination type: $destination"
}
$stagedZip = Join-Path $staging "$pluginId-$([Guid]::NewGuid().ToString('N')).zip"
try {
    $archive = [IO.Compression.ZipFile]::Open($stagedZip, [IO.Compression.ZipArchiveMode]::Create)
    try {
        foreach ($name in $expected) {
            [IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
                $archive, (Join-Path $output $name), "$pluginId/$name", [IO.Compression.CompressionLevel]::Optimal) | Out-Null
        }
    } finally {
        $archive.Dispose()
    }

    $archive = [IO.Compression.ZipFile]::OpenRead($stagedZip)
    try {
        if ($archive.Entries.Count -ne $expected.Count) { throw 'Unexpected number of ZIP entries.' }
        foreach ($name in $expected) {
            $entry = $archive.GetEntry("$pluginId/$name")
            if ($null -eq $entry) { throw "Missing ZIP entry: $name" }
            $sourceHash = (Get-FileHash -LiteralPath (Join-Path $output $name) -Algorithm SHA256).Hash
            $stream = $entry.Open()
            try {
                if ((Get-FileHash -InputStream $stream -Algorithm SHA256).Hash -ne $sourceHash) {
                    throw "ZIP readback differs for $name."
                }
            } finally { $stream.Dispose() }
        }
        $reader = [IO.StreamReader]::new($archive.GetEntry("$pluginId/plugin.json").Open())
        try { Confirm-Manifest ($reader.ReadToEnd()) } finally { $reader.Dispose() }
    } finally {
        $archive.Dispose()
    }

    Move-Item -LiteralPath $stagedZip -Destination $destination -Force
    $sha256 = (Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash
    Write-Host "SHA-256 $sha256"
    [pscustomobject]@{
        Path = $destination
        Version = $version
        AssetEditorVersion = $hostVersion
        SHA256 = $sha256
    }
} finally {
    if (Test-Path -LiteralPath $stagedZip -PathType Leaf) { Remove-Item -LiteralPath $stagedZip }
}
