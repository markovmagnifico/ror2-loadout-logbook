param(
  [string]$GameDir = "C:\Program Files (x86)\Steam\steamapps\common\Risk of Rain 2",
  [string]$AssetRipper = "C:\Users\alex\Tools\AssetRipper_2.0.0\app\AssetRipper.GUI.Free.exe",
  [int]$Port = 5781
)
# Re-extracts game facts (skill names/descriptions/cooldowns, base stats, item rarities) and icons from a local
# Risk of Rain 2 install, using AssetRipper in headless mode. Read-only against the game: it builds small
# hard-linked "stage" folders so AssetRipper only loads the bundles we need, then deletes those links.
# Writes: assets\skills, assets\portraits, assets\items, gamedata\*.json.  Afterwards run tools\export-site-data.ps1.
$ErrorActionPreference = "Stop"
$root = $PSScriptRoot; $tools = "$root\tools"; $work = "$tools\.work"
$data = "$GameDir\Risk of Rain 2_Data"; $bundleDir = "$data\StreamingAssets\aa\StandaloneWindows64"
if (-not (Test-Path $bundleDir)) { throw "Game not found at $GameDir" }
if (-not (Test-Path $AssetRipper)) { throw "AssetRipper not found at $AssetRipper" }
New-Item -ItemType Directory -Force $work | Out-Null
$base = "http://127.0.0.1:$Port"

function New-Stage($name, $regex) {
  $dst = "$work\$name"; if (Test-Path $dst) { Remove-Item -Recurse -Force $dst }
  $dd = "$dst\Risk of Rain 2_Data"
  New-Item -ItemType Directory -Force "$dd\Managed", "$dd\StreamingAssets\aa\StandaloneWindows64" | Out-Null
  $link = { param($a, $b) New-Item -ItemType HardLink -Path $b -Target $a | Out-Null }
  & $link "$GameDir\Risk of Rain 2.exe" "$dst\Risk of Rain 2.exe"
  Get-ChildItem $data -File | ForEach-Object { & $link $_.FullName "$dd\$($_.Name)" }
  Get-ChildItem "$data\Managed" -File | ForEach-Object { & $link $_.FullName "$dd\Managed\$($_.Name)" }
  Get-ChildItem "$data\StreamingAssets\aa" -File | ForEach-Object { & $link $_.FullName "$dd\StreamingAssets\aa\$($_.Name)" }
  $b = @(Get-ChildItem $bundleDir -File | Where-Object { $_.Name -match $regex })
  $b | ForEach-Object { & $link $_.FullName "$dd\StreamingAssets\aa\StandaloneWindows64\$($_.Name)" }
  "stage $name : $($b.Count) bundles"; return $dst
}
function Invoke-Load($dir) {
  curl.exe -s -m 60 -o NUL -X POST "$base/Reset" | Out-Null
  $code = curl.exe -s -m 900 -o NUL -w "%{http_code}" -X POST --data-urlencode "Path=$dir" "$base/LoadFolder"
  if ($code -notmatch '^(200|302|303)$') { throw "AssetRipper LoadFolder failed ($code)" }
}

# 1. stage folders
$surv = 'ror2-base-(commando|huntress|bandit2|toolbot|engi|mage|merc|treebot|loader|croco|captain)','ror2-dlc1-(railgunner|voidsurvivor)','ror2-dlc2-(chef|falseson|seeker)','ror2-dlc3-(dronetech|drifter)','ror2-dlc4-(acolyte|enforcer)'
# some skills take their icon from the achievement icons or shared drone/DLC bundles
$surv += 'ror2-base-achievements','ror2-dlc3-drones','ror2-dlc4'
$stageSkills = (New-Stage "stage_skills" ('^(' + ($surv -join '|') + ')_(static_)?assets_all_'))[-1]
$ids = Get-Content "$tools\item_bundles.txt" | Where-Object { $_ -and $_ -notmatch '^\s*#' } | ForEach-Object { [regex]::Escape($_.Trim()) }
$stageItems = (New-Stage "stage_items" ('^ror2-(base|dlc\d)-(' + ($ids -join '|') + ')_(static_)?assets_all_'))[-1]

# 2. AssetRipper headless
$proc = Start-Process -FilePath $AssetRipper -ArgumentList @('--headless', '--port', $Port, '--log-path', "$work\assetripper.log") -PassThru -WindowStyle Hidden
try {
  $ok = $false; foreach ($i in 1..60) { Start-Sleep -Seconds 1; if ((curl.exe -s -m 3 -o NUL -w "%{http_code}" "$base/") -match '^\d{3}$' -and $LASTEXITCODE -eq 0) { $ok = $true; break } }
  if (-not $ok) { throw "AssetRipper did not start" }
  $lang = "$GameDir\Risk of Rain 2_Data\StreamingAssets\Language\en"
  New-Item -ItemType Directory -Force "$root\assets" | Out-Null

  # 3. skills, bodies, portraits
  "loading survivor bundles..."; Invoke-Load $stageSkills
  & "$tools\ar_scan.ps1" -Base $base -OutDir $work
  & "$tools\ar_icons.ps1" -Base $base -Scratch $work -OutDir "$root\assets" -LangDir $lang

  # 4. items and equipment
  "loading item bundles..."; Invoke-Load $stageItems
  & "$tools\ar_items.ps1" -Base $base -Scratch $work -OutDir "$root\assets" -LangDir $lang

  # 5. publish indexes into gamedata
  "skills_index.json", "bodies_index.json", "items_index.json" | ForEach-Object { Copy-Item "$work\$_" "$root\gamedata\$_" -Force }
  "game data updated. Run .\tools\export-site-data.ps1, then npm run build to check the site."
} finally {
  if ($proc -and -not $proc.HasExited) { Stop-Process -Id $proc.Id -Force }
  # the stage folders only contain hard links; removing them never touches the game install
  foreach ($d in $stageSkills, $stageItems) { if ($d -and (Test-Path $d)) { Remove-Item -Recurse -Force $d } }
}
