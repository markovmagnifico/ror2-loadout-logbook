param(
  [string]$Baseline = "$PSScriptRoot\..\research\synth\baseline.md",
  [string]$Extra = "$PSScriptRoot\..\research\synth\rankings_extra.tsv",
  [string]$Out = "$PSScriptRoot\..\research\synth\rankings.tsv"
)
# Builds one row per (item, source, grade) from:
#  - baseline.md's Sources column, e.g. "E-G(#24), W25(B)". Rank-only entries (#n of N) become grades by position:
#    top 10% S, next 25% A, middle 30% B, next 25% C, bottom 10% D.
#  - rankings_extra.tsv (item<TAB>source<TAB>grade<TAB>note), hand-read from further tier-list transcripts.
# Then prints per-item medians. Output: rankings.tsv (item, source, grade, how).
$size = @{ 'E-W' = 35; 'E-G' = 41; 'E-V' = 14; 'E-R' = 34; 'E-M' = 5 }
$toGrade = { param($p, $n) $f = ($p - 0.5) / $n; if ($f -lt 0.10) { 'S' } elseif ($f -lt 0.35) { 'A' } elseif ($f -lt 0.65) { 'B' } elseif ($f -lt 0.90) { 'C' } else { 'D' } }
$rows = New-Object System.Collections.Generic.List[object]
foreach ($line in [IO.File]::ReadAllLines((Resolve-Path $Baseline), [Text.Encoding]::UTF8)) {
  if ($line -notmatch '^\|' -or $line -match '^\|\s*(-|Item|Id)') { continue }
  $c = @($line.Trim().Trim('|').Split('|') | ForEach-Object { $_.Trim() }); if ($c.Count -lt 5 -or $c[1] -notmatch '^[SABCD]') { continue }
  foreach ($m in [regex]::Matches($c[4], '([A-Z][A-Z0-9-]*\d*)\(([^)]+)\)')) {
    $src = $m.Groups[1].Value; $v = $m.Groups[2].Value.Trim()
    if ($v -match '^#(\d+)' -and $size.ContainsKey($src)) { $rows.Add([pscustomobject]@{ item = $c[0]; source = $src; grade = (& $toGrade ([int]$Matches[1]) $size[$src]); how = "rank $v of $($size[$src])" }) }
    elseif ($v -match '^[SABCDF][+-]?$') { $g = $v.Substring(0,1); if ($g -eq 'F') { $g = 'D' }; $rows.Add([pscustomobject]@{ item = $c[0]; source = $src; grade = $g; how = 'tier' }) }
  }
}
if (Test-Path $Extra) {
  foreach ($line in [IO.File]::ReadAllLines((Resolve-Path $Extra), [Text.Encoding]::UTF8)) {
    if (-not $line.Trim() -or $line.StartsWith('#')) { continue }
    $c = $line.Split("`t"); $g = $c[2].Trim().Substring(0,1).ToUpper(); if ($g -eq 'F') { $g = 'D' }
    $rows.Add([pscustomobject]@{ item = $c[0].Trim(); source = $c[1].Trim(); grade = $g; how = $(if ($c.Count -gt 3) { $c[3] } else { 'tier' }) })
  }
}
# Seekers of the Storm items reworked in 2025: rankings made before the rework (W24, R24, S25) no longer apply to them
$reworked = "Warped Echo","Luminous Shot","Chance Doll","Electric Boomerang","Breaching Fin","War Bonds","Seed of Life","Elusive Antlers","Longstanding Solitude","Bolstering Lantern","Noxious Thorn","Unstable Transmitter","Growth Nectar","Prayer Beads","Sale Star","Antler Shield","Knockback Fin"
$rows = [System.Collections.Generic.List[object]]@($rows | Where-Object { -not ($_.item -in $reworked -and $_.source -in "W24","R24","S25") })
# one grade per (item, source): later entries (hand-read) win
$dedup = @{}; foreach ($r in $rows) { $dedup["$($r.item)|$($r.source)"] = $r }
$final = $dedup.Values | Sort-Object item, source
"item`tsource`tgrade`thow" | Out-File $Out -Encoding utf8
$final | ForEach-Object { "$($_.item)`t$($_.source)`t$($_.grade)`t$($_.how)" } | Out-File $Out -Append -Encoding utf8
$by = $final | Group-Object item
"items with any ranking: $($by.Count); rows: $($final.Count)"
$by | Group-Object { $_.Count } | Sort-Object { [int]$_.Name } | ForEach-Object { "  n=$($_.Name): $($_.Count) items" }
