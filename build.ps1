# Builds Krypton-Player-Subtitle-Animation.zip from module/ (no wrapping folder inside the ZIP).
param(
    [string]$OutName = "Krypton-Player-Subtitle-Animation.zip"
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$ModuleDir = Join-Path $Root "module"
$OutZip = Join-Path $Root $OutName

if (-not (Test-Path (Join-Path $ModuleDir "manifest.json"))) {
    throw "Missing module\manifest.json at $ModuleDir"
}

if (Test-Path $OutZip) {
    Remove-Item $OutZip -Force
}

Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$zip = [System.IO.Compression.ZipFile]::Open($OutZip, [System.IO.Compression.ZipArchiveMode]::Create)
try {
    $parts = @("manifest.json", "shaders", "images", "presets", "fonts")
    foreach ($part in $parts) {
        $full = Join-Path $ModuleDir $part
        if (-not (Test-Path $full)) { continue }
        $item = Get-Item $full
        if ($item.PSIsContainer) {
            Get-ChildItem -Path $full -Recurse -File | ForEach-Object {
                if ($_.Name -eq ".DS_Store" -or $_.Name -eq "Thumbs.db") { return }
                $rel = $_.FullName.Substring($ModuleDir.Length + 1).Replace('\', '/')
                [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
                    $zip,
                    $_.FullName,
                    $rel,
                    [System.IO.Compression.CompressionLevel]::Optimal
                ) | Out-Null
            }
        } else {
            [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
                $zip,
                $item.FullName,
                $item.Name,
                [System.IO.Compression.CompressionLevel]::Optimal
            ) | Out-Null
        }
    }
} finally {
    $zip.Dispose()
}

$size = (Get-Item $OutZip).Length
Write-Host "Built $OutZip ($size bytes)"
