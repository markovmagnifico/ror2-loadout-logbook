param(
  [ValidateSet('defs','icons')][string]$Phase,
  [string]$Base = "http://127.0.0.1:5781",
  [string]$Work = "$PSScriptRoot\.work",
  [string]$OutDir = "$PSScriptRoot\..\assets",
  [string]$LangDir
)
# Full item/equipment catalogue, read-only against an AssetRipper session.
#  defs : with all *_static_* bundles loaded, finds every ItemDef / EquipmentDef / ItemTierDef and writes
#         $Work\catalog_defs.json (tokens, English text, tier, flags).
#  icons: with the matching *_assets_all_* bundles loaded, crops each def's icon (sprite named
#         tex<Asset>Icon, else the bundle's only "...Icon" sprite) into assets\items\<token>.png.
Add-Type -AssemblyName System.Net.Http, System.Drawing
$hc = New-Object System.Net.Http.HttpClient; $hc.Timeout = [TimeSpan]::FromSeconds(120)
function Get-Url($path, $json, $extra) { "$Base$path" + "?Path=" + [uri]::EscapeDataString($json) + $extra }
function Get-Text($path, $json) { $hc.GetStringAsync((Get-Url $path $json "")).Result }
function Get-Bytes($path, $json, $extra) { $hc.GetByteArrayAsync((Get-Url $path $json $extra)).Result }
function Get-Links($html, $kind) { [regex]::Matches($html, 'href="/' + $kind + '/View\?Path=([^"]+)"[^>]*>([^<]*)<') | ForEach-Object { [pscustomobject]@{ Path = [uri]::UnescapeDataString([Net.WebUtility]::HtmlDecode($_.Groups[1].Value)); Text = $_.Groups[2].Value } } }
function Get-Rows($colPath) {
  $ch = Get-Text "/Collections/View" $colPath
  foreach ($m in [regex]::Matches($ch, '(?s)<tr[^>]*>(.*?)</tr>')) {
    $r = [Net.WebUtility]::HtmlDecode([uri]::UnescapeDataString($m.Groups[1].Value)); $d = [regex]::Match($r, '"D":(-?\d+)').Groups[1].Value
    $cells = @([regex]::Matches($r, '(?s)<t[dh][^>]*>(.*?)</t[dh]>') | ForEach-Object { ($_.Groups[1].Value -replace '<[^>]+>', '').Trim() })
    if ($d -and $cells.Count -ge 3) { [pscustomobject]@{ D = $d; Class = $cells[$cells.Count-2]; Name = $cells[$cells.Count-1]; Path = '{"C":' + $colPath + ',"D":' + $d + '}' } }
  }
}
function Field($y, $k) { $m = [regex]::Match($y, "(?m)^\s*$k\s*:\s*(.*)$"); if ($m.Success) { $m.Groups[1].Value.Trim() } }
$prefixOf = { param($bundle) $bundle -replace '_(static_)?assets_all_.*$', '' }

if ($Phase -eq 'defs') {
  $lang = @{}
  Get-ChildItem $LangDir -Filter *.json | ForEach-Object { $t = [IO.File]::ReadAllText($_.FullName, [Text.Encoding]::UTF8); foreach ($m in [regex]::Matches($t, '"([A-Za-z0-9_]+)"\s*:\s*"((?:[^"\\]|\\.)*)"')) { try { $lang[$m.Groups[1].Value] = ConvertFrom-Json ('"' + $m.Groups[2].Value + '"') } catch { } } }
  $clean = { param($s) if ($s) { (($s -replace '<[^>]+>', '') -replace '\s+', ' ').Trim() } }
  $defs = @(); $tiers = @{}; $n = 0
  $bundles = @(Get-Links (Get-Text "/Bundles/View" '{"P":[]}') "Bundles")
  foreach ($b in $bundles) {
    $n++; if ($n % 50 -eq 0) { "  ...$n / $($bundles.Count) bundles, $($defs.Count) defs" }
    foreach ($c in (Get-Links (Get-Text "/Bundles/View" $b.Path) "Collections")) {
      foreach ($r in (Get-Rows $c.Path)) {
        if ($r.Class -ne 'MonoBehaviour') { continue }
        try { $y = Get-Text "/Assets/Yaml" $r.Path } catch { continue }
        if ($y -match '(?m)^\s*_tier:\s*\d+' -and $y -match '(?m)^\s*colorIndex:') {
          $tiers[$r.D] = [pscustomobject]@{ Name = (Field $y 'm_Name'); Tier = [int](Field $y '_tier') }
        } elseif ($y -match 'pickupIconSprite:' -and $y -match '(?m)^\s*nameToken:') {
          $nt = Field $y 'nameToken'; $isEq = $y -match '(?m)^\s*(cooldown|canDrop):'
          $defs += [pscustomobject]@{
            Kind = $(if ($isEq) { 'equipment' } else { 'item' }); Asset = (Field $y 'm_Name'); Token = $nt
            Name = (& $clean $lang[$nt]); Pickup = (& $clean $lang[(Field $y 'pickupToken')]); Desc = (& $clean $lang[(Field $y 'descriptionToken')])
            DeprecatedTier = (Field $y 'deprecatedTier'); TierDef = [regex]::Match($y, '_itemTierDef: \{m_FileID: -?\d+, m_PathID: (-?\d+)').Groups[1].Value
            Hidden = (Field $y 'hidden'); CanRemove = (Field $y 'canRemove'); CanDrop = (Field $y 'canDrop')
            IsLunar = (Field $y 'isLunar'); IsBoss = (Field $y 'isBoss'); Cooldown = (Field $y 'cooldown'); ColorIndex = (Field $y 'colorIndex')
            Tags = (([regex]::Matches($y, '(?m)^\s*-\s*(\d+)\s*$') | ForEach-Object { $_.Groups[1].Value }) -join ',')
            Bundle = $b.Text; Prefix = (& $prefixOf $b.Text) }
        }
      }
    }
  }
  foreach ($d in $defs) { if ($d.TierDef -and $tiers.ContainsKey($d.TierDef)) { $d | Add-Member TierName $tiers[$d.TierDef].Name; $d | Add-Member TierFromDef $tiers[$d.TierDef].Tier } }
  $defs | ConvertTo-Json -Depth 3 | Out-File "$Work\catalog_defs.json" -Encoding utf8
  $tiers.GetEnumerator() | ForEach-Object { [pscustomobject]@{ D = $_.Key; Name = $_.Value.Name; Tier = $_.Value.Tier } } | ConvertTo-Json | Out-File "$Work\catalog_tiers.json" -Encoding utf8
  "defs $($defs.Count) (items $(@($defs | Where-Object Kind -eq 'item').Count), equipment $(@($defs | Where-Object Kind -eq 'equipment').Count)); tier defs $($tiers.Count)"
}

if ($Phase -eq 'icons') {
  $defs = (Get-Content "$Work\catalog_defs.json" -Raw | ConvertFrom-Json) | ForEach-Object { $_ }
  New-Item -ItemType Directory -Force "$OutDir\items" | Out-Null
  $sprites = @()
  foreach ($b in (Get-Links (Get-Text "/Bundles/View" '{"P":[]}') "Bundles")) {
    foreach ($c in (Get-Links (Get-Text "/Bundles/View" $b.Path) "Collections")) {
      $sprites += Get-Rows $c.Path | Where-Object Class -eq 'Sprite' | ForEach-Object { $_ | Add-Member Prefix (& $prefixOf $b.Text) -PassThru }
    }
  }
  "sprites loaded: $($sprites.Count)"
  $got = 0
  foreach ($d in $defs) {
    $file = "items/" + ($d.Token -replace '_NAME$', '').ToLower() + ".png"
    if (Test-Path "$OutDir\$file") { $d | Add-Member -Force File $file; $got++; continue }
    $cand = @($sprites | Where-Object { $_.Name -ieq ('tex' + $d.Asset + 'Icon') })
    if (-not $cand) { $cand = @($sprites | Where-Object { $_.Prefix -eq $d.Prefix -and $_.Name -match 'Icon$' -and $_.Name -notmatch 'Buff' }) }
    $cand = @($cand | Group-Object Name | ForEach-Object { $_.Group[0] })
    if ($cand.Count -ne 1) { continue }
    try {
      $sp = $cand[0].Path; $y = Get-Text "/Assets/Yaml" $sp
      $r = [regex]::Match($y, '(?s)m_Rect:\s*serializedVersion: \d+\s*x: ([\d.]+)\s*y: ([\d.]+)\s*width: ([\d.]+)\s*height: ([\d.]+)')
      $bytes = Get-Bytes "/Assets/Image" $sp "&Extension=png"; $ms = New-Object IO.MemoryStream(, $bytes); $bmp = [Drawing.Bitmap]::FromStream($ms)
      $x = [double]$r.Groups[1].Value; $yy = [double]$r.Groups[2].Value; $w = [double]$r.Groups[3].Value; $h = [double]$r.Groups[4].Value
      $rect = New-Object Drawing.Rectangle([int]$x, [int]($bmp.Height - $yy - $h), [int]$w, [int]$h)
      $cl = $bmp.Clone($rect, $bmp.PixelFormat); $o = New-Object Drawing.Bitmap(96, 96); $g = [Drawing.Graphics]::FromImage($o); $g.InterpolationMode = 'HighQualityBicubic'; $g.DrawImage($cl, 0, 0, 96, 96); $g.Dispose()
      $o.Save("$OutDir\$file", [Drawing.Imaging.ImageFormat]::Png); $o.Dispose(); $cl.Dispose(); $bmp.Dispose()
      $d | Add-Member -Force File $file; $got++
    } catch { }
  }
  $defs | ConvertTo-Json -Depth 3 | Out-File "$Work\catalog_defs.json" -Encoding utf8
  "icons: $got / $($defs.Count)"
}
