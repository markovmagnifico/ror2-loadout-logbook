param([string]$Items = "$PSScriptRoot\..\src\items.js")
# Keeps survivor adjustments consistent with the general grades after those change:
# direction "u" (better on this survivor) is never graded below the general grade, "d" never above it. If the general
# grade has caught up with the survivor grade, the item simply matches it (no longer shown as better/worse).
$u = New-Object Text.UTF8Encoding $false
$t = [IO.File]::ReadAllText((Resolve-Path $Items), $u); $hdr = $t.Substring(0, $t.IndexOf('const ITEMDATA'))
$j = $t.Substring($t.IndexOf('{')).TrimEnd().TrimEnd(';') | ConvertFrom-Json
$ord = 'SABCD'; $n = 0
foreach ($sv in $j.surv.PSObject.Properties) {
  foreach ($row in $sv.Value) {
    $b = $j.base.($row[0]); if (-not $b) { continue }
    $gi = $ord.IndexOf($row[1]); $bi = $ord.IndexOf($b[0]); $old = $row[1]
    if ($row[5] -eq 'u' -and $gi -gt $bi) { $gi = $bi }
    elseif ($row[5] -eq 'd' -and $gi -lt $bi) { $gi = $bi }
    $row[1] = $ord[$gi].ToString(); if ($row[1] -ne $old) { $n++; "{0} / {1}: {2} -> {3} (general {4}, dir {5})" -f $sv.Name, $row[0], $old, $row[1], $b[0], $row[5] }
  }
}
"adjusted: $n"
[IO.File]::WriteAllText((Resolve-Path $Items), $hdr + "const ITEMDATA = " + ($j | ConvertTo-Json -Depth 6 -Compress) + ";`n", $u)
