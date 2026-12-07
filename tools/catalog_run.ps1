param(
  [string]$GameDir = "C:\Program Files (x86)\Steam\steamapps\common\Risk of Rain 2",
  [string]$AssetRipper = "C:\Users\alex\Tools\AssetRipper_2.0.0\app\AssetRipper.GUI.Free.exe",
  [int]$Port = 5781,
  [switch]$SkipDefs
)
# Builds the full item/equipment catalogue: gamedata\catalog.json + assets\items\*.png. Read-only against the game.
# 1) loads every *_static_* bundle and reads all ItemDefs/EquipmentDefs/ItemTierDefs (tools\ar_catalog.ps1 -Phase defs)
# 2) loads the matching *_assets_all_* bundles in ~300 MB batches and crops icons (-Phase icons)
$ErrorActionPreference = "Stop"
$root = Split-Path $PSScriptRoot; $work = "$PSScriptRoot\.work"; New-Item -ItemType Directory -Force $work | Out-Null
$data = "$GameDir\Risk of Rain 2_Data"; $bdir = "$data\StreamingAssets\aa\StandaloneWindows64"; $lang = "$data\StreamingAssets\Language\en"
$base = "http://127.0.0.1:$Port"
function New-Stage($name, [string[]]$files) {
  $dst = "$work\$name"; if (Test-Path $dst) { Remove-Item -Recurse -Force $dst }
  $dd = "$dst\Risk of Rain 2_Data"; New-Item -ItemType Directory -Force "$dd\Managed", "$dd\StreamingAssets\aa\StandaloneWindows64" | Out-Null
  $link = { param($a, $b) New-Item -ItemType HardLink -Path $b -Target $a | Out-Null }
  & $link "$GameDir\Risk of Rain 2.exe" "$dst\Risk of Rain 2.exe"
  Get-ChildItem $data -File | ForEach-Object { & $link $_.FullName "$dd\$($_.Name)" }
  Get-ChildItem "$data\Managed" -File | ForEach-Object { & $link $_.FullName "$dd\Managed\$($_.Name)" }
  Get-ChildItem "$data\StreamingAssets\aa" -File | ForEach-Object { & $link $_.FullName "$dd\StreamingAssets\aa\$($_.Name)" }
  foreach ($f in $files) { & $link "$bdir\$f" "$dd\StreamingAssets\aa\StandaloneWindows64\$f" }
  return $dst
}
function Remove-Stage($dir) {
  curl.exe -s -m 60 -o NUL -X POST "$base/Reset" | Out-Null
  foreach ($i in 1..10) { try { Remove-Item -Recurse -Force $dir -ErrorAction Stop; return } catch { Start-Sleep 2 } }
  Write-Warning "could not remove $dir"
}
function Invoke-Load($dir) {
  curl.exe -s -m 60 -o NUL -X POST "$base/Reset" | Out-Null
  $code = curl.exe -s -m 1800 -o NUL -w "%{http_code}" -X POST --data-urlencode "Path=$dir" "$base/LoadFolder"
  if ($code -notmatch '^(200|302|303)$') { throw "LoadFolder failed ($code)" }
}
$proc = Start-Process -FilePath $AssetRipper -ArgumentList @('--headless', '--port', $Port, '--log-path', "$work\assetripper_catalog.log") -PassThru -WindowStyle Hidden
$stages = @()
try {
  foreach ($i in 1..60) { Start-Sleep 1; curl.exe -s -m 3 -o NUL "$base/"; if ($LASTEXITCODE -eq 0) { break } }
  if (-not $SkipDefs) {
    $static = @(Get-ChildItem $bdir -File -Filter "*_static_assets_all_*" | ForEach-Object Name)
    "defs: staging $($static.Count) static bundles"
    $s = New-Stage "stage_static" $static; $stages += $s; Invoke-Load $s
    & "$PSScriptRoot\ar_catalog.ps1" -Phase defs -Base $base -Work $work -LangDir $lang
    Remove-Stage $s
  }
  $defs = (Get-Content "$work\catalog_defs.json" -Raw | ConvertFrom-Json) | ForEach-Object { $_ }
  $prefixes = $defs | ForEach-Object Prefix | Sort-Object -Unique
  $assetFiles = @(Get-ChildItem $bdir -File -Filter "*_assets_all_*" | Where-Object { $_.Name -notlike '*_static_*' -and ($_.Name -replace '_assets_all_.*$', '') -in $prefixes } | Sort-Object Name)
  "icons: $($assetFiles.Count) asset bundles for $($prefixes.Count) item prefixes"
  $batch = @(); $size = 0; $batches = @()
  foreach ($f in $assetFiles) { if ($size + $f.Length -gt 300MB -and $batch) { $batches += ,$batch; $batch = @(); $size = 0 }; $batch += $f.Name; $size += $f.Length }
  if ($batch) { $batches += ,$batch }
  $n = 0
  foreach ($bt in $batches) {
    $n++; $s = New-Stage "stage_icons" $bt; $stages += $s; Invoke-Load $s
    "batch $n/$($batches.Count): " + (& "$PSScriptRoot\ar_catalog.ps1" -Phase icons -Base $base -Work $work -OutDir "$root\assets" | Select-Object -Last 1)
    Remove-Stage $s
  }
  Copy-Item "$work\catalog_defs.json" "$root\gamedata\catalog.json" -Force
  "catalog written to gamedata\catalog.json"
} finally {
  if ($proc -and -not $proc.HasExited) { Stop-Process -Id $proc.Id -Force }
  foreach ($s in $stages) { if (Test-Path $s) { Remove-Item -Recurse -Force $s } }
}
