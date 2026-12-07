param(
  [Parameter(Mandatory)][string]$BundleRegex,   # which StreamingAssets bundles to load
  [string[]]$PathIds = @(),                      # sprite PathIDs to look for
  [string]$NamePattern = '',                     # and/or sprite names matching this regex
  [string]$GameDir = "C:\Program Files (x86)\Steam\steamapps\common\Risk of Rain 2",
  [string]$AssetRipper = "C:\Users\alex\Tools\AssetRipper_2.0.0\app\AssetRipper.GUI.Free.exe",
  [int]$Port = 5782
)
# Diagnostic: loads a set of bundles in AssetRipper and reports which bundle holds the given sprites
# (by PathID or name). Used to find icons that skills reference from other bundles. Read-only.
$ErrorActionPreference = "Stop"
$work = "$PSScriptRoot\.work"; $dst = "$work\stage_find"; $data = "$GameDir\Risk of Rain 2_Data"
if (Test-Path $dst) { Remove-Item -Recurse -Force $dst }
$dd = "$dst\Risk of Rain 2_Data"; New-Item -ItemType Directory -Force "$dd\Managed", "$dd\StreamingAssets\aa\StandaloneWindows64" | Out-Null
$link = { param($a, $b) New-Item -ItemType HardLink -Path $b -Target $a | Out-Null }
& $link "$GameDir\Risk of Rain 2.exe" "$dst\Risk of Rain 2.exe"
Get-ChildItem $data -File | ForEach-Object { & $link $_.FullName "$dd\$($_.Name)" }
Get-ChildItem "$data\Managed" -File | ForEach-Object { & $link $_.FullName "$dd\Managed\$($_.Name)" }
Get-ChildItem "$data\StreamingAssets\aa" -File | ForEach-Object { & $link $_.FullName "$dd\StreamingAssets\aa\$($_.Name)" }
$b = @(Get-ChildItem "$data\StreamingAssets\aa\StandaloneWindows64" -File | Where-Object { $_.Name -match $BundleRegex })
$b | ForEach-Object { & $link $_.FullName "$dd\StreamingAssets\aa\StandaloneWindows64\$($_.Name)" }
"bundles: $($b.Count)"
$base = "http://127.0.0.1:$Port"
$proc = Start-Process -FilePath $AssetRipper -ArgumentList @('--headless', '--port', $Port, '--log-path', "$work\assetripper_find.log") -PassThru -WindowStyle Hidden
try {
  foreach ($i in 1..60) { Start-Sleep 1; curl.exe -s -m 3 -o NUL "$base/"; if ($LASTEXITCODE -eq 0) { break } }
  curl.exe -s -m 900 -o NUL -X POST --data-urlencode "Path=$dst" "$base/LoadFolder"
  Add-Type -AssemblyName System.Net.Http
  $hc = New-Object System.Net.Http.HttpClient; $hc.Timeout = [TimeSpan]::FromSeconds(120)
  function Get-Text($path, $json) { $hc.GetStringAsync("$base$path" + "?Path=" + [uri]::EscapeDataString($json)).Result }
  function Get-Links($html, $kind) { [regex]::Matches($html, 'href="/' + $kind + '/View\?Path=([^"]+)"[^>]*>([^<]*)<') | ForEach-Object { [pscustomobject]@{ Path = [uri]::UnescapeDataString([Net.WebUtility]::HtmlDecode($_.Groups[1].Value)); Text = $_.Groups[2].Value } } }
  $found = @()
  foreach ($bl in (Get-Links (Get-Text "/Bundles/View" '{"P":[]}') "Bundles")) {
    foreach ($c in (Get-Links (Get-Text "/Bundles/View" $bl.Path) "Collections")) {
      $ch = Get-Text "/Collections/View" $c.Path
      foreach ($m in [regex]::Matches($ch, '(?s)<tr[^>]*>(.*?)</tr>')) {
        $r = [Net.WebUtility]::HtmlDecode([uri]::UnescapeDataString($m.Groups[1].Value)); $d = [regex]::Match($r, '"D":(-?\d+)').Groups[1].Value
        $cells = @([regex]::Matches($r, '(?s)<t[dh][^>]*>(.*?)</t[dh]>') | ForEach-Object { ($_.Groups[1].Value -replace '<[^>]+>', '').Trim() })
        if (-not $d -or $cells.Count -lt 3 -or $cells[$cells.Count-2] -ne 'Sprite') { continue }
        $name = $cells[$cells.Count-1]
        if (($PathIds -contains $d) -or ($NamePattern -and $name -match $NamePattern)) {
          $found += [pscustomobject]@{ D = $d; Name = $name; Bundle = $bl.Text; Path = '{"C":' + $c.Path + ',"D":' + $d + '}' }
        }
      }
    }
  }
  $found | ConvertTo-Json -Depth 3 | Out-File "$work\found_sprites.json" -Encoding utf8
  $found | Select-Object D, Name, Bundle | Format-Table -AutoSize | Out-String -Width 250
} finally {
  if ($proc -and -not $proc.HasExited) { Stop-Process -Id $proc.Id -Force }
  if (Test-Path $dst) { Remove-Item -Recurse -Force $dst }
}
