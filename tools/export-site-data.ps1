param([string]$Root = "$PSScriptRoot\..")
# Turns the extracted game data (gamedata\*.json + assets\) into what the site reads:
#   src\data\game.json  - skill text/cooldowns, survivor stats, the item catalogue
#   public\icons\...    - icons resized for the page (skills 72px jpg, portraits 132px png, items 64px + 128px png)
# Run after update-from-game.ps1. Windows-only (System.Drawing); the site build itself never needs it.
$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.Drawing
$Root = (Resolve-Path $Root).Path
$utf8 = New-Object Text.UTF8Encoding $false
function Read-Json($p) { (Get-Content $p -Raw -Encoding UTF8 | ConvertFrom-Json) | ForEach-Object { $_ } }
$jpg = [Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | Where-Object MimeType -eq 'image/jpeg'
$ep = New-Object Drawing.Imaging.EncoderParameters(1); $ep.Param[0] = New-Object Drawing.Imaging.EncoderParameter([Drawing.Imaging.Encoder]::Quality, [long]88)
$pub = "$Root\public\icons"
if (Test-Path $pub) { Remove-Item $pub -Recurse -Force }
function Save-Icon($file, $dir, $size, [switch]$Jpeg) {
  # returns the icon's path relative to public\icons, or $null when the source sprite is missing
  if (-not $file) { return $null }; $p = Join-Path "$Root\assets" $file; if (-not (Test-Path $p)) { return $null }
  $name = [IO.Path]::GetFileNameWithoutExtension($file) + $(if ($Jpeg) { ".jpg" } else { ".png" })
  $outDir = Join-Path $pub $dir; New-Item -ItemType Directory -Force $outDir | Out-Null
  $img = [Drawing.Image]::FromFile($p); $bmp = New-Object Drawing.Bitmap($size, $size); $g = [Drawing.Graphics]::FromImage($bmp)
  $g.InterpolationMode = 'HighQualityBicubic'; $g.PixelOffsetMode = 'HighQuality'
  if ($Jpeg) { $g.Clear([Drawing.Color]::FromArgb(22, 32, 46)) }
  $g.DrawImage($img, 0, 0, $size, $size); $g.Dispose(); $img.Dispose()
  if ($Jpeg) { $bmp.Save("$outDir\$name", $jpg, $ep) } else { $bmp.Save("$outDir\$name", [Drawing.Imaging.ImageFormat]::Png) }
  $bmp.Dispose(); return "$dir/$name"
}
# skills, grouped by survivor bundle key
$keys = 'commando','huntress','bandit2','toolbot','engi','mage','merc','treebot','loader','croco','captain','railgunner','voidsurvivor','seeker','falseson','chef','dronetech','drifter','enforcer','acolyte'
$skills = [ordered]@{}; foreach ($k in $keys) { $skills[$k] = New-Object Collections.ArrayList }
foreach ($s in (Read-Json "$Root\gamedata\skills_index.json")) {
  if (-not $s.Name) { continue }
  $k = [regex]::Match($s.Bundle, '^ror2-(?:base|dlc\d)-([a-z0-9]+)_').Groups[1].Value
  if (-not $skills.Contains($k)) { continue }
  [void]$skills[$k].Add([ordered]@{ a = [string]$s.Asset; n = [string]$s.Name; d = [string]$s.Desc; cd = [string]$s.Cooldown; st = [string]$s.Stock; i = (Save-Icon $s.Icon "skills" 72 -Jpeg) })
}
$survBodies = 'COMMANDO','HUNTRESS','BANDIT2','TOOLBOT','ENGI','MAGE','MERC','TREEBOT','LOADER','CROCO','CAPTAIN','RAILGUNNER','VOIDSURVIVOR','SEEKER','FALSESON','CHEF','DRONETECH','DRIFTER','ENFORCER2','ACOLYTE'
$bodies = [ordered]@{}
foreach ($b in (Read-Json "$Root\gamedata\bodies_index.json")) {
  $t = $b.Token -replace '_BODY_NAME$', ''
  if ($t -notin $survBodies) { continue }
  $bodies[$t] = [ordered]@{ hp = [string]$b.Health; lh = [string]$b.LvlHealth; rg = [string]$b.Regen; dmg = [string]$b.Damage; ar = [string]$b.Armor; sp = [string]$b.Speed; img = (Save-Icon $b.Portrait "portraits" 132) }
}
# item/equipment catalogue (gamedata\catalog.json from tools\catalog_run.ps1); older items_index.json icons fill gaps
$oldIcons = @{}; foreach ($it in (Read-Json "$Root\gamedata\items_index.json")) { if ($it.Name -and $it.File) { $oldIcons[$it.Name] = $it.File } }
$tierCat = @{ 0 = 'white'; 1 = 'green'; 2 = 'red'; 3 = 'lunar'; 4 = 'boss'; 6 = 'void'; 7 = 'void'; 8 = 'void'; 9 = 'void'; 10 = 'food'; 11 = 'cursed'; 12 = 'page'; 13 = 'hex' }
$items = [ordered]@{}
foreach ($it in (Read-Json "$Root\gamedata\catalog.json")) {
  if (-not $it.Name -or $it.Hidden -eq '1' -or $it.Prefix -match 'junk' -or $it.Name -match '\((Consumed|Broken)\)|^(Item|Strange) Scrap|^Scrap' -or $it.Name -cmatch '^[A-Z0-9_]+$' -or $it.Asset -match 'Consumed$') { continue }
  if ($it.Kind -eq 'equipment') {
    if ($it.Pickup -match '^Become an aspect') { $cat = 'aspect' } elseif ($it.Asset -eq 'QuestVolatileBattery') { continue } elseif ($it.IsLunar -eq '1') { $cat = 'lunareq' } else { $cat = 'equip' }
  } else {
    $tier = if ("$($it.TierFromDef)" -match '^\d+$') { [int]"$($it.TierFromDef)" } elseif ("$($it.DeprecatedTier)" -match '^\d+$') { [int]"$($it.DeprecatedTier)" } else { 5 }
    if ($it.Asset -eq 'CursedBook') { $tier = 12 }  # The N'tormat: untiered key item that holds the pages; list it with them
    if (-not $tierCat.ContainsKey($tier)) { continue }; $cat = $tierCat[$tier]
  }
  $nm = ([string]$it.Name).Trim(); if (-not $nm -or $items.Contains($nm) -or $nm -in 'Artifact Key','Defensive Microbots','Encrypted Cerebellum','Exposed Cerebellum','Shredded Page') { continue }
  $file = if ($it.File) { $it.File } else { $oldIcons[$it.Name] }
  $icon = Save-Icon $file "items" 64; if ($icon) { [void](Save-Icon $file "items-lg" 128) }
  $items[$nm] = [ordered]@{ c = $cat; k = [string]$it.Kind; p = [string]$it.Pickup; d = [string]$it.Desc; cd = $(if ($it.Kind -eq 'equipment') { [string]$it.Cooldown } else { "" }); i = $icon }
}
$gb = if (Test-Path "$Root\gamedata\game_build.txt") { ((Get-Content "$Root\gamedata\game_build.txt" -Raw).Trim() -split "`t")[0] } else { "unknown" }
$json = [ordered]@{ build = $gb; skills = $skills; bodies = $bodies; items = $items } | ConvertTo-Json -Depth 6 -Compress
[IO.File]::WriteAllText("$Root\src\data\game.json", $json, $utf8)
$n = (Get-ChildItem $pub -Recurse -File).Count; $mb = [math]::Round(((Get-ChildItem $pub -Recurse -File | Measure-Object Length -Sum).Sum) / 1MB, 1)
"wrote src\data\game.json ($($items.Count) items) and $n icons ($mb MB) in public\icons"
