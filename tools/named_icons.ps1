param(
  [string]$GameDir = "C:\Program Files (x86)\Steam\steamapps\common\Risk of Rain 2",
  [string]$AssetRipper = "C:\Users\alex\Tools\AssetRipper_2.0.0\app\AssetRipper.GUI.Free.exe",
  [int]$Port = 5783
)
# Icons whose sprite is not named tex<Asset>Icon. Maps catalogue Asset -> sprite-name regex, loads only the
# bundles involved, crops the first matching sprite into assets\items\<token>.png and records it in
# gamedata\catalog.json. Read-only against the game.
$ErrorActionPreference = "Stop"
$root = Split-Path $PSScriptRoot -Parent
$map = [ordered]@{
  LightningStrikeOnHit = '^texLightningStrikeOnHit$'; LunarSecondaryReplacement = '^texHooksOfHeresyIcon$'
  LunarSpecialReplacement = '^texBirdHeart$'; LunarUtilityReplacement = '^texBirdFootIcon$'; LunarPrimaryReplacement = '^texBirdEyeIcon$'
  RoboBallBuddy = '^texEmpathyChip$'; BossHunter = '^texTricornIcon$'; FragileDamageBonus = '^texDelicateWatchIcon$'
  HealingPotion = '^texHealingPotion$'; HealAndRevive = '^texSeedOfLifeIcon$'; HexMountain = '^texHexIconMountain$'
  PageSummonFeralToddlers = '^texFanaticSummonsIcon$'; PageWarpGate = '^texWarpGateIcon$'; PageUpgradeItem = '^texDarkAlchemyIcon$'
  PageTeamInvisibility = '^texShadowCloakIcon$'; PageDie = '^texDieIcon$'; PagePurify = '^texPurifyIcon$'; PageClarity = '^texClarityIcon$'
  CursedBook = '^texChapterIcon$'
  VoidMegaCrabItem = '^texMegaCrabItem$'; DronesDropDynamite = '^texDestructibleSpawnerIcon$'
  PowerOrbSphere = '^texPowerOrbIcon$'  # MoneyLoan points at texNullIcon: the game has no icon for it
}
$bundleRx = 'lightningstrikeonhit|lunarskillreplacements|roboballbuddy|bosshunter|fragiledamagebonus|healingpotion|healandrevive|hexmountain|cursedbook|voidmegacrab|voidraidcrab|voidwardcrab|^ror2-dlc1_(static_)?assets|destructiblespawneritem_assets|powerorbpedestal_assets'
$work = "$PSScriptRoot\.work"; $dst = "$work\stage_named"; $data = "$GameDir\Risk of Rain 2_Data"
if (Test-Path $dst) { Remove-Item -Recurse -Force $dst }
$dd = "$dst\Risk of Rain 2_Data"; New-Item -ItemType Directory -Force "$dd\Managed", "$dd\StreamingAssets\aa\StandaloneWindows64" | Out-Null
$link = { param($a, $b) New-Item -ItemType HardLink -Path $b -Target $a | Out-Null }
& $link "$GameDir\Risk of Rain 2.exe" "$dst\Risk of Rain 2.exe"
Get-ChildItem $data -File | ForEach-Object { & $link $_.FullName "$dd\$($_.Name)" }
Get-ChildItem "$data\Managed" -File | ForEach-Object { & $link $_.FullName "$dd\Managed\$($_.Name)" }
Get-ChildItem "$data\StreamingAssets\aa" -File | ForEach-Object { & $link $_.FullName "$dd\StreamingAssets\aa\$($_.Name)" }
Get-ChildItem "$data\StreamingAssets\aa\StandaloneWindows64" -File | Where-Object { $_.Name -match $bundleRx } | ForEach-Object { & $link $_.FullName "$dd\StreamingAssets\aa\StandaloneWindows64\$($_.Name)" }
$base = "http://127.0.0.1:$Port"
$proc = Start-Process -FilePath $AssetRipper -ArgumentList @('--headless', '--port', $Port, '--log-path', "$work\assetripper_named.log") -PassThru -WindowStyle Hidden
try {
  foreach ($i in 1..60) { Start-Sleep 1; curl.exe -s -m 3 -o NUL "$base/"; if ($LASTEXITCODE -eq 0) { break } }
  curl.exe -s -m 900 -o NUL -X POST --data-urlencode "Path=$dst" "$base/LoadFolder"
  Add-Type -AssemblyName System.Net.Http, System.Drawing
  $hc = New-Object System.Net.Http.HttpClient; $hc.Timeout = [TimeSpan]::FromSeconds(120)
  function Get-Url($path, $json, $extra) { "$base$path" + "?Path=" + [uri]::EscapeDataString($json) + $extra }
  function Get-Text($path, $json) { $hc.GetStringAsync((Get-Url $path $json "")).Result }
  function Get-Links($html, $kind) { [regex]::Matches($html, 'href="/' + $kind + '/View\?Path=([^"]+)"[^>]*>([^<]*)<') | ForEach-Object { [pscustomobject]@{ Path = [uri]::UnescapeDataString([Net.WebUtility]::HtmlDecode($_.Groups[1].Value)); Text = $_.Groups[2].Value } } }
  $sprites = @()
  foreach ($bl in (Get-Links (Get-Text "/Bundles/View" '{"P":[]}') "Bundles")) {
    foreach ($c in (Get-Links (Get-Text "/Bundles/View" $bl.Path) "Collections")) {
      foreach ($m in [regex]::Matches((Get-Text "/Collections/View" $c.Path), '(?s)<tr[^>]*>(.*?)</tr>')) {
        $r = [Net.WebUtility]::HtmlDecode([uri]::UnescapeDataString($m.Groups[1].Value)); $d = [regex]::Match($r, '"D":(-?\d+)').Groups[1].Value
        $cells = @([regex]::Matches($r, '(?s)<t[dh][^>]*>(.*?)</t[dh]>') | ForEach-Object { ($_.Groups[1].Value -replace '<[^>]+>', '').Trim() })
        if ($d -and $cells.Count -ge 3 -and $cells[$cells.Count-2] -eq 'Sprite') { $sprites += [pscustomobject]@{ Name = $cells[$cells.Count-1]; Path = '{"C":' + $c.Path + ',"D":' + $d + '}' } }
      }
    }
  }
  "sprites: $($sprites.Count)"
  $cat = Get-Content "$root\gamedata\catalog.json" -Raw -Encoding UTF8 | ConvertFrom-Json
  foreach ($asset in $map.Keys) {
    $def = $cat | Where-Object Asset -eq $asset | Select-Object -First 1
    $sp = $sprites | Where-Object { $_.Name -match $map[$asset] -and $_.Name -notmatch '(?i)buff|consumed|hud|broken|achievement' } | Select-Object -First 1
    if (-not $def -or -not $sp) { "MISS  $asset"; continue }
    $file = "items/" + ($def.Token -replace '_NAME$', '').ToLower() + ".png"
    $y = Get-Text "/Assets/Yaml" $sp.Path
    $rr = [regex]::Match($y, '(?s)m_Rect:\s*serializedVersion: \d+\s*x: ([\d.]+)\s*y: ([\d.]+)\s*width: ([\d.]+)\s*height: ([\d.]+)')
    $bytes = $hc.GetByteArrayAsync((Get-Url "/Assets/Image" $sp.Path "&Extension=png")).Result
    $bmp = [Drawing.Bitmap]::FromStream((New-Object IO.MemoryStream(, $bytes)))
    $x = [double]$rr.Groups[1].Value; $yy = [double]$rr.Groups[2].Value; $w = [double]$rr.Groups[3].Value; $h = [double]$rr.Groups[4].Value
    $cl = $bmp.Clone((New-Object Drawing.Rectangle([int]$x, [int]($bmp.Height - $yy - $h), [int]$w, [int]$h)), $bmp.PixelFormat)
    $o = New-Object Drawing.Bitmap(96, 96); $g = [Drawing.Graphics]::FromImage($o); $g.InterpolationMode = 'HighQualityBicubic'; $g.DrawImage($cl, 0, 0, 96, 96); $g.Dispose()
    $o.Save("$root\assets\$file", [Drawing.Imaging.ImageFormat]::Png); $o.Dispose(); $cl.Dispose(); $bmp.Dispose()
    $def | Add-Member -Force File $file
    "OK    $asset <- $($sp.Name)"
  }
  $cat | ConvertTo-Json -Depth 3 | Out-File "$root\gamedata\catalog.json" -Encoding utf8
} finally {
  if ($proc -and -not $proc.HasExited) { Stop-Process -Id $proc.Id -Force }
  if (Test-Path $dst) { Remove-Item -Recurse -Force $dst }
}

