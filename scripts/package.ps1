param(
    [string]$ReleaseCommit = 'HEAD'
)

$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path -Parent $PSScriptRoot
$outputPath = Join-Path $projectRoot 'dist'
$commit = git -C $projectRoot rev-parse --verify --end-of-options "${ReleaseCommit}^{commit}"
if ($LASTEXITCODE -ne 0) { throw 'ReleaseCommit must identify a local Git commit.' }
New-Item -ItemType Directory -Force -Path $outputPath | Out-Null
$scratch = Join-Path $outputPath ([Guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $scratch | Out-Null
try {
    $components = [ordered]@{
        'wp-main-theme' = 'themes/wp-main-theme'
        'wp-store-catalog' = 'plugins/wp-store-catalog'
    }
    $releaseFiles = foreach ($component in $components.Keys) {
        $fileName = "$component.zip"
        $zip = Join-Path $scratch $fileName
        git -C $projectRoot archive --format=zip "--prefix=$component/" "--output=$zip" "${commit}:$($components[$component])"
        if ($LASTEXITCODE -ne 0) { throw "Could not package $component from $commit." }
        [ordered]@{ file = $fileName; bytes = (Get-Item -LiteralPath $zip).Length; sha256 = (Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash.ToLowerInvariant() }
    }
    $manifest = [ordered]@{ commit = $commit; packages = @($releaseFiles) }
    $manifest | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $scratch 'release-manifest.json') -Encoding utf8
    foreach ($name in @($releaseFiles.file) + 'release-manifest.json') {
        Move-Item -LiteralPath (Join-Path $scratch $name) -Destination (Join-Path $outputPath $name) -Force
        Write-Output "Created dist/$name"
    }
} finally {
    Get-ChildItem -LiteralPath $scratch -File | Remove-Item
    Remove-Item -LiteralPath $scratch
}
