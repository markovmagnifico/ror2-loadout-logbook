param([string]$Base = "http://127.0.0.1:5781", [string]$Scratch, [string]$OutDir, [string]$LangDir)
# Read-only against AssetRipper: crops skill icons and portraits, writes PNGs + a JSON index.
Add-Type -AssemblyName System.Net.Http, System.Drawing
$hc = New-Object System.Net.Http.HttpClient; $hc.Timeout = [TimeSpan]::FromSeconds(120)
function Get-Url($path, $json, $extra) { "$Base$path" + "?Path=" + [uri]::EscapeDataString($json) + $extra }
function Get-Text($path, $json) { $hc.GetStringAsync((Get-Url $path $json "")).Result }
function Get-Bytes($path, $json, $extra) { $hc.GetByteArrayAsync((Get-Url $path $json $extra)).Result }

# language tokens
$lang = @{}
Get-ChildItem $LangDir -Filter *.json | ForEach-Object {
  $t = [IO.File]::ReadAllText($_.FullName, [Text.Encoding]::UTF8)
  foreach ($m in [regex]::Matches($t, '"([A-Za-z0-9_]+)"\s*:\s*"((?:[^"\\]|\\.)*)"')) {
    try { $lang[$m.Groups[1].Value] = ConvertFrom-Json ('"' + $m.Groups[2].Value + '"') } catch { }
  }
}
$skills = (Get-Content "$Scratch\ar_skills.json" -Raw | ConvertFrom-Json) | ForEach-Object { $_ }
$bodies = (Get-Content "$Scratch\ar_bodies.json" -Raw | ConvertFrom-Json) | ForEach-Object { $_ }
$sprites = @{}; (Get-Content "$Scratch\ar_sprites.json" -Raw | ConvertFrom-Json) | ForEach-Object { $_ } | ForEach-Object { $sprites[$_.D] = $_ }
New-Item -ItemType Directory -Force "$OutDir\skills", "$OutDir\portraits" | Out-Null
$atlas = @{}
function Get-Atlas($spritePath) {
  $y = Get-Text "/Assets/Yaml" $spritePath
  $tex = [regex]::Match($y, 'texture: \{m_FileID: -?\d+, m_PathID: (-?\d+)').Groups[1].Value
  $r = [regex]::Match($y, '(?s)m_Rect:\s*serializedVersion: \d+\s*x: ([\d.]+)\s*y: ([\d.]+)\s*width: ([\d.]+)\s*height: ([\d.]+)')
  $key = $tex
  if (-not $atlas.ContainsKey($key)) {
    $bytes = Get-Bytes "/Assets/Image" $spritePath "&Extension=png"
    $ms = New-Object IO.MemoryStream(, $bytes); $atlas[$key] = [Drawing.Bitmap]::FromStream($ms)
  }
  return @{ Bmp = $atlas[$key]; X = [double]$r.Groups[1].Value; Y = [double]$r.Groups[2].Value; W = [double]$r.Groups[3].Value; H = [double]$r.Groups[4].Value }
}
function Save-Crop($a, $file) {
  $top = $a.Bmp.Height - $a.Y - $a.H
  $rect = New-Object Drawing.Rectangle([int][math]::Round($a.X), [int][math]::Round($top), [int][math]::Round($a.W), [int][math]::Round($a.H))
  $c = $a.Bmp.Clone($rect, $a.Bmp.PixelFormat)
  $size = 96; $o = New-Object Drawing.Bitmap($size, $size); $g = [Drawing.Graphics]::FromImage($o)
  $g.InterpolationMode = 'HighQualityBicubic'; $g.DrawImage($c, 0, 0, $size, $size); $g.Dispose()
  $o.Save($file, [Drawing.Imaging.ImageFormat]::Png); $o.Dispose(); $c.Dispose()
}
$clean = { param($s) if ($s) { ($s -replace '<[^>]+>', '').Trim() } }
$out = @()
foreach ($s in $skills) {
  $file = $null
  if (-not $s.Asset -or $s.Asset -match '[:\s]') { $s.Asset = 'tok_' + $s.Token + '_' + ($s.Icon -replace '-','m') }
  if ($s.Icon -and $sprites.ContainsKey($s.Icon)) {
    try { $a = Get-Atlas $sprites[$s.Icon].Path; $file = "skills/$($s.Asset).png"; Save-Crop $a "$OutDir\$file" } catch { $file = $null; Write-Output "icon fail $($s.Asset): $($_.Exception.Message)" }
  }
  $out += [pscustomobject]@{ Asset = $s.Asset; Bundle = $s.Bundle; Token = $s.Token; Name = (& $clean $lang[$s.Token]); Desc = (& $clean $lang[$s.DescToken]); Cooldown = $s.Cooldown; Stock = $s.Stock; Icon = $file }
}
$bout = @()
foreach ($b in $bodies) {
  if ($b.NameToken -notmatch '_BODY_NAME$') { continue }
  $file = $null
  $col = [regex]::Match($b.Path, '^\{"C":(.*),"D":-?\d+\}$').Groups[1].Value
  try {
    $bytes = Get-Bytes "/Assets/Image" ('{"C":' + $col + ',"D":' + $b.Portrait + '}') "&Extension=png"
    $file = "portraits/$($b.NameToken -replace '_BODY_NAME$','').png"; [IO.File]::WriteAllBytes("$OutDir\$file", $bytes)
  } catch { Write-Output "portrait fail $($b.NameToken)" }
  $bout += [pscustomobject]@{ Token = $b.NameToken; Name = $lang[$b.NameToken]; Health = $b.Health; LvlHealth = $b.LvlHealth; Regen = $b.Regen; Damage = $b.Damage; Armor = $b.Armor; Speed = $b.Speed; Portrait = $file }
}
$out | ConvertTo-Json -Depth 3 | Out-File "$Scratch\skills_index.json" -Encoding utf8
$bout | ConvertTo-Json -Depth 3 | Out-File "$Scratch\bodies_index.json" -Encoding utf8
"skills $($out.Count), with icon $(@($out | Where-Object Icon).Count); bodies $($bout.Count), with portrait $(@($bout | Where-Object Portrait).Count)"
