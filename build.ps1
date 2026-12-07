param([string]$Out = "$PSScriptRoot\dist\index.html")
# Builds the single-file guide: src/template.html + data + content + game data, with icons embedded as data URIs.
$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.Drawing
$root = $PSScriptRoot; $src = "$root\src"
$utf8 = New-Object Text.UTF8Encoding $false
function Read-Json($p) { (Get-Content $p -Raw -Encoding UTF8 | ConvertFrom-Json) | ForEach-Object { $_ } }
$jpg = [Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | Where-Object MimeType -eq 'image/jpeg'
$ep = New-Object Drawing.Imaging.EncoderParameters(1); $ep.Param[0] = New-Object Drawing.Imaging.EncoderParameter([Drawing.Imaging.Encoder]::Quality, [long]86)
function To-DataUri($file, $size, [switch]$Jpeg) {
  if (-not $file) { return $null }; $p = Join-Path "$root\assets" $file; if (-not (Test-Path $p)) { return $null }
  $img = [Drawing.Image]::FromFile($p); $bmp = New-Object Drawing.Bitmap($size, $size); $g = [Drawing.Graphics]::FromImage($bmp)
  $g.InterpolationMode = 'HighQualityBicubic'; if ($Jpeg) { $g.Clear([Drawing.Color]::FromArgb(22, 32, 46)) }; $g.DrawImage($img, 0, 0, $size, $size); $g.Dispose(); $img.Dispose()
  $ms = New-Object IO.MemoryStream
  if ($Jpeg) { $bmp.Save($ms, $jpg, $ep); $mime = "image/jpeg" } else { $bmp.Save($ms, [Drawing.Imaging.ImageFormat]::Png); $mime = "image/png" }
  $bmp.Dispose(); return "data:$mime;base64," + [Convert]::ToBase64String($ms.ToArray())
}
# skills grouped by survivor bundle key
$keys = 'commando','huntress','bandit2','toolbot','engi','mage','merc','treebot','loader','croco','captain','railgunner','voidsurvivor','seeker','falseson','chef','dronetech','drifter','enforcer','acolyte'
$skills = @{}; foreach ($k in $keys) { $skills[$k] = @() }
foreach ($s in (Read-Json "$root\gamedata\skills_index.json")) {
  if (-not $s.Name) { continue }
  $k = [regex]::Match($s.Bundle, '^ror2-(?:base|dlc\d)-([a-z0-9]+)_').Groups[1].Value
  if (-not $skills.ContainsKey($k)) { continue }
  $skills[$k] += [ordered]@{ a = [string]$s.Asset; n = [string]$s.Name; d = [string]$s.Desc; cd = $s.Cooldown; st = $s.Stock; i = (To-DataUri $s.Icon 72 -Jpeg) }
}
$survBodies = 'COMMANDO','HUNTRESS','BANDIT2','TOOLBOT','ENGI','MAGE','MERC','TREEBOT','LOADER','CROCO','CAPTAIN','RAILGUNNER','VOIDSURVIVOR','SEEKER','FALSESON','CHEF','DRONETECH','DRIFTER','ENFORCER2','ACOLYTE'
$bodies = [ordered]@{}
foreach ($b in (Read-Json "$root\gamedata\bodies_index.json")) {
  $t = $b.Token -replace '_BODY_NAME$', ''
  if ($t -notin $survBodies) { continue }
  $bodies[$t] = [ordered]@{ hp = $b.Health; lh = $b.LvlHealth; rg = $b.Regen; dmg = $b.Damage; ar = $b.Armor; sp = $b.Speed; img = (To-DataUri $b.Portrait 132) }
}
# full item/equipment catalogue (gamedata\catalog.json from tools\catalog_run.ps1); older items_index.json icons fill gaps
$oldIcons = @{}; foreach ($it in (Read-Json "$root\gamedata\items_index.json")) { if ($it.Name -and $it.File) { $oldIcons[$it.Name] = $it.File } }
$tierCat = @{ 0 = 'white'; 1 = 'green'; 2 = 'red'; 3 = 'lunar'; 4 = 'boss'; 6 = 'void'; 7 = 'void'; 8 = 'void'; 9 = 'void'; 10 = 'food'; 11 = 'cursed'; 12 = 'page'; 13 = 'hex' }
$items = [ordered]@{}
foreach ($it in (Read-Json "$root\gamedata\catalog.json")) {
  if (-not $it.Name -or $it.Hidden -eq '1' -or $it.Prefix -match 'junk' -or $it.Name -match '\((Consumed|Broken)\)|^(Item|Strange) Scrap|^Scrap' -or $it.Name -cmatch '^[A-Z0-9_]+$' -or $it.Asset -match 'Consumed$') { continue }
  if ($it.Kind -eq 'equipment') {
    if ($it.Pickup -match '^Become an aspect') { $cat = 'aspect' } elseif ($it.Asset -eq 'QuestVolatileBattery') { continue } elseif ($it.IsLunar -eq '1') { $cat = 'lunareq' } else { $cat = 'equip' }
  } else {
    $tier = if ("$($it.TierFromDef)" -match '^\d+$') { [int]"$($it.TierFromDef)" } elseif ("$($it.DeprecatedTier)" -match '^\d+$') { [int]"$($it.DeprecatedTier)" } else { 5 }
    if (-not $tierCat.ContainsKey($tier)) { continue }; $cat = $tierCat[$tier]
  }
  $nm = ([string]$it.Name).Trim(); if (-not $nm -or $items.Contains($nm) -or $nm -in 'Artifact Key','Defensive Microbots','Encrypted Cerebellum','Exposed Cerebellum','Shredded Page') { continue }
  $file = if ($it.File) { $it.File } else { $oldIcons[$it.Name] }
  $items[$nm] = [ordered]@{ c = $cat; k = $it.Kind; p = [string]$it.Pickup; d = [string]$it.Desc; cd = $(if ($it.Kind -eq 'equipment') { $it.Cooldown }); i = (To-DataUri $file 56) }
}
$game = "const GAME = " + ([ordered]@{ skills = $skills; bodies = $bodies; items = $items } | ConvertTo-Json -Depth 6 -Compress) + ";"
$t = [IO.File]::ReadAllText("$src\template.html", $utf8)
$t = $t.Replace("/*__DATA__*/", [IO.File]::ReadAllText("$src\data.js", $utf8))
$t = $t.Replace("/*__CONTENT__*/", [IO.File]::ReadAllText("$src\content.js", $utf8))
$t = $t.Replace("/*__ITEMS__*/", $(if (Test-Path "$src\items.js") { [IO.File]::ReadAllText("$src\items.js", $utf8) } else { "const ITEMDATA = {base:{},surv:{}};" }))
$t = $t.Replace("/*__GAME__*/", $game)
$t = $t.Replace("<!--__SOURCES_GENERAL__-->", [IO.File]::ReadAllText("$src\sources_general.html", $utf8))
$t = $t.Replace("<!--__SOURCES_REDDIT__-->", [IO.File]::ReadAllText("$src\sources_reddit.html", $utf8))
$gb = if (Test-Path "$root\gamedata\game_build.txt") { ((Get-Content "$root\gamedata\game_build.txt" -Raw).Trim() -split "`t")[0] } else { "unknown" }
$t = $t.Replace("__BUILT__", (Get-Date -Format "d MMM yyyy")).Replace("__GAMEBUILD__", $gb)
New-Item -ItemType Directory -Force (Split-Path $Out) | Out-Null
[IO.File]::WriteAllText($Out, $t, $utf8)
"built $Out  (" + [math]::Round((Get-Item $Out).Length / 1MB, 2) + " MB)"
