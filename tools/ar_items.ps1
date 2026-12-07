param([string]$Base = "http://127.0.0.1:5781", [string]$Scratch, [string]$OutDir, [string]$LangDir)
# Read-only against AssetRipper: finds ItemDef/EquipmentDef assets, crops pickup icons, records tier fields.
Add-Type -AssemblyName System.Net.Http, System.Drawing
$hc = New-Object System.Net.Http.HttpClient; $hc.Timeout = [TimeSpan]::FromSeconds(120)
function Get-Url($path, $json, $extra) { "$Base$path" + "?Path=" + [uri]::EscapeDataString($json) + $extra }
function Get-Text($path, $json) { $hc.GetStringAsync((Get-Url $path $json "")).Result }
function Get-Bytes($path, $json, $extra) { $hc.GetByteArrayAsync((Get-Url $path $json $extra)).Result }
function Get-Links($html, $kind) { [regex]::Matches($html, 'href="/' + $kind + '/View\?Path=([^"]+)"[^>]*>([^<]*)<') | ForEach-Object { [pscustomobject]@{ Path = [uri]::UnescapeDataString([Net.WebUtility]::HtmlDecode($_.Groups[1].Value)); Text = $_.Groups[2].Value } } }
$lang = @{}
Get-ChildItem $LangDir -Filter *.json | ForEach-Object { $t = [IO.File]::ReadAllText($_.FullName, [Text.Encoding]::UTF8); foreach ($m in [regex]::Matches($t, '"([A-Za-z0-9_]+)"\s*:\s*"((?:[^"\\]|\\.)*)"')) { try { $lang[$m.Groups[1].Value] = ConvertFrom-Json ('"' + $m.Groups[2].Value + '"') } catch { } } }
New-Item -ItemType Directory -Force "$OutDir\items" | Out-Null
$root = Get-Text "/Bundles/View" '{"P":[]}'
$bundles = Get-Links $root "Bundles" | Where-Object { $_.Text -match '^ror2-' }
$defs = @(); $sprites = @{}; $tierDefs = @{}; $spriteList = @()
foreach ($b in $bundles) {
  foreach ($c in (Get-Links (Get-Text "/Bundles/View" $b.Path) "Collections")) {
    $ch = Get-Text "/Collections/View" $c.Path
    $rows = [regex]::Matches($ch, '(?s)<tr[^>]*>(.*?)</tr>') | ForEach-Object {
      $r = [Net.WebUtility]::HtmlDecode([uri]::UnescapeDataString($_.Groups[1].Value)); $d = [regex]::Match($r, '"D":(-?\d+)').Groups[1].Value
      $cells = @([regex]::Matches($r, '(?s)<t[dh][^>]*>(.*?)</t[dh]>') | ForEach-Object { ($_.Groups[1].Value -replace '<[^>]+>', '').Trim() })
      if ($d -and $cells.Count -ge 3) { [pscustomobject]@{ D = $d; Class = $cells[$cells.Count-2]; Name = $cells[$cells.Count-1] } } }
    foreach ($r in $rows) {
      $ap = '{"C":' + $c.Path + ',"D":' + $r.D + '}'
      if ($r.Class -eq 'Sprite') { $sprites[$r.D] = $ap; $spriteList += [pscustomobject]@{ Name = $r.Name; Path = $ap; Prefix = ($b.Text -replace '_(static_)?assets_all_.*$','') }; continue }
      if ($r.Class -ne 'MonoBehaviour') { continue }
      try { $y = Get-Text "/Assets/Yaml" $ap } catch { continue }
      if ($y -match 'pickupIconSprite:' -and $y -match '(?m)^\s*nameToken:') {
        $nt = [regex]::Match($y, '(?m)^\s*nameToken:\s*(\S+)').Groups[1].Value
        $tierLines = ([regex]::Matches($y, '(?m)^\s*(deprecatedTier|_itemTierDef|tier|isLunar|isBoss|colorIndex)\s*:.*$') | ForEach-Object { $_.Value.Trim() }) -join ' ; '
        $defs += [pscustomobject]@{ Token = $nt; Name = $lang[$nt]; Kind = $(if ($nt -like 'EQUIPMENT_*') { 'equipment' } else { 'item' });
          Icon = [regex]::Match($y, 'pickupIconSprite: \{m_FileID: -?\d+, m_PathID: (-?\d+)').Groups[1].Value; Tier = $tierLines; Bundle = $b.Text; Asset = [regex]::Match($y, '(?m)^\s*m_Name:\s*(\S+)').Groups[1].Value; Prefix = ($b.Text -replace '_(static_)?assets_all_.*$','') }
      } elseif ($y -match 'tier:' -and $y -match 'colorIndex:' -and $y -match 'm_Name:\s*(\S*Tier\S*)') {
        $tierDefs[$r.D] = ($Matches[1] + ' | ' + (([regex]::Matches($y, '(?m)^\s*(tier|colorIndex)\s*:.*$') | ForEach-Object { $_.Value.Trim() }) -join ' ; '))
      }
    }
  }
}
$atlas = @{}
foreach ($d in $defs) {
  $cand = @($spriteList | Where-Object { $_.Name -ieq ('tex' + $d.Asset + 'Icon') })
  if (-not $cand) { $cand = @($spriteList | Where-Object { $_.Prefix -eq $d.Prefix -and $_.Name -match 'Icon$' -and $_.Name -notmatch 'Buff' }) }
  $cand = @($cand | Group-Object Name | ForEach-Object { $_.Group[0] })
  if ($cand.Count -ne 1) { Write-Output "no unique icon for $($d.Name) [$($d.Asset)] candidates: $(($cand.Name) -join ',')"; continue }
  $sp = $cand[0].Path
  try {
    $y = Get-Text "/Assets/Yaml" $sp
    $r = [regex]::Match($y, '(?s)m_Rect:\s*serializedVersion: \d+\s*x: ([\d.]+)\s*y: ([\d.]+)\s*width: ([\d.]+)\s*height: ([\d.]+)')
    $bytes = Get-Bytes "/Assets/Image" $sp "&Extension=png"; $ms = New-Object IO.MemoryStream(, $bytes); $bmp = [Drawing.Bitmap]::FromStream($ms)
    $x=[double]$r.Groups[1].Value; $yy=[double]$r.Groups[2].Value; $w=[double]$r.Groups[3].Value; $h=[double]$r.Groups[4].Value
    $rect = New-Object Drawing.Rectangle([int]$x, [int]($bmp.Height - $yy - $h), [int]$w, [int]$h)
    $c = $bmp.Clone($rect, $bmp.PixelFormat); $o = New-Object Drawing.Bitmap(96, 96); $g = [Drawing.Graphics]::FromImage($o); $g.InterpolationMode = 'HighQualityBicubic'; $g.DrawImage($c, 0, 0, 96, 96); $g.Dispose()
    $file = "items/" + ($d.Token -replace '_NAME$','').ToLower() + ".png"; $o.Save("$OutDir\$file", [Drawing.Imaging.ImageFormat]::Png); $o.Dispose(); $c.Dispose(); $bmp.Dispose()
    $d | Add-Member -NotePropertyName File -NotePropertyValue $file
  } catch { Write-Output "icon fail $($d.Token): $($_.Exception.Message)" }
}
$defs | ConvertTo-Json -Depth 3 | Out-File "$Scratch\items_index.json" -Encoding utf8
$tierDefs.GetEnumerator() | ForEach-Object { "$($_.Key) => $($_.Value)" } | Out-File "$Scratch\tierdefs.txt" -Encoding utf8
"defs $($defs.Count), with icon file $(@($defs | Where-Object File).Count), tierdefs $($tierDefs.Count)"
