param([string]$Rankings = "$PSScriptRoot\..\research\synth\rankings.tsv", [string]$Items = "$PSScriptRoot\..\src\items.js", [switch]$DryRun)
# Sets each item's general grade to the median of the independent rankings in rankings.tsv (when there are 2+),
# and stores the ranking count plus a contested flag (rankings 2+ tiers apart). Items with 0-1 rankings keep their grade. Prints every change.
$u = New-Object Text.UTF8Encoding $false
$t = [IO.File]::ReadAllText((Resolve-Path $Items), $u); $hdr = $t.Substring(0, $t.IndexOf('const ITEMDATA'))
$j = $t.Substring($t.IndexOf('{')).TrimEnd().TrimEnd(';') | ConvertFrom-Json
$ord = 'SABCD'
$rows = Import-Csv (Resolve-Path $Rankings) -Delimiter "`t" -Encoding UTF8
$changes = @()
foreach ($g in ($rows | Group-Object item)) {
  $b = $j.base.($g.Name); if (-not $b) { "no item: $($g.Name)"; continue }
  $vals = @($g.Group | ForEach-Object { $ord.IndexOf($_.grade) } | Sort-Object)
  $n = $vals.Count; $b[2] = $n
  $spread = ($vals | Measure-Object -Maximum).Maximum - ($vals | Measure-Object -Minimum).Minimum
  if ($b.Count -lt 4) { $j.base.($g.Name) = $b = @($b[0], $b[1], $b[2], 0) }
  $b[3] = [int]($n -ge 2 -and $spread -ge 2)
  if ($n -lt 2) { continue }
  $mid = if ($n % 2) { $vals[($n - 1) / 2] } else { $m = ($vals[$n/2 - 1] + $vals[$n/2]) / 2; if ($m -lt 2) { [Math]::Ceiling($m) } else { [Math]::Floor($m) } }
  $new = $ord[[int]$mid].ToString()
  if ($new -ne $b[0]) { $changes += "{0}: {1} -> {2}   ({3})" -f $g.Name, $b[0], $new, (($g.Group | ForEach-Object { "$($_.source) $($_.grade)" }) -join ', '); $b[0] = $new }
}
$changes
"changed: $($changes.Count)"
if (-not $DryRun) { [IO.File]::WriteAllText((Resolve-Path $Items), $hdr + "const ITEMDATA = " + ($j | ConvertTo-Json -Depth 6 -Compress) + ";`n", $u) }
