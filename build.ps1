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
$items = [ordered]@{}
foreach ($it in (Read-Json "$root\gamedata\items_index.json")) {
  if (-not $it.Name) { continue }
  $tier = [regex]::Match([string]$it.Tier, 'deprecatedTier: (\d+)').Groups[1].Value
  $items[$it.Name] = [ordered]@{ t = $(if ($tier) { [int]$tier } else { -1 }); k = $it.Kind; i = (To-DataUri $it.File 64) }
}
$game = "const GAME = " + ([ordered]@{ skills = $skills; bodies = $bodies; items = $items } | ConvertTo-Json -Depth 6 -Compress) + ";"
$t = [IO.File]::ReadAllText("$src\template.html", $utf8)
$t = $t.Replace("/*__DATA__*/", [IO.File]::ReadAllText("$src\data.js", $utf8))
$t = $t.Replace("/*__CONTENT__*/", [IO.File]::ReadAllText("$src\content.js", $utf8))
$t = $t.Replace("/*__GAME__*/", $game)
$t = $t.Replace("<!--__SOURCES_GENERAL__-->", [IO.File]::ReadAllText("$src\sources_general.html", $utf8))
$t = $t.Replace("<!--__SOURCES_REDDIT__-->", [IO.File]::ReadAllText("$src\sources_reddit.html", $utf8))
New-Item -ItemType Directory -Force (Split-Path $Out) | Out-Null
[IO.File]::WriteAllText($Out, $t, $utf8)
"built $Out  (" + [math]::Round((Get-Item $Out).Length / 1MB, 2) + " MB)"
