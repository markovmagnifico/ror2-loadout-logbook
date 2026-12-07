param([string]$Rows = "$PSScriptRoot\.work\synth_rows.json", [string]$Out = "$PSScriptRoot\..\src\items.js")
# One-off generator: turns the parsed research tables into src\items.js (ITEMDATA). After generation,
# src\items.js is hand-maintained; re-running overwrites it, so only do that for a fresh research pass.
$r = (Get-Content $Rows -Raw -Encoding UTF8 | ConvertFrom-Json) | ForEach-Object { $_ } | Where-Object { $_.sec -notmatch 'Sources' }
$surv = 'Commando','Huntress','Bandit','MUL-T','Engineer','Artificer','Mercenary','REX','Loader','Acrid','Captain','Railgunner','Void Fiend','Seeker','False Son','CHEF','Operator','Drifter','Enforcer','Acolyte'
$clean = { param($s) (([string]$s) -replace '\*\*', '' -replace '\s+', ' ').Trim() }
$conf = { param($s) switch -regex ([string]$s) { '^high' { 'h' } '^med' { 'm' } '^low' { 'l' } default { '' } } }
$base = [ordered]@{}
foreach ($x in ($r | Where-Object src -like 'baseline*')) {
  $n = $x.PSObject.Properties['item'].Value; if ($base.Contains($n)) { continue }
  $nsrc = @(([string]$x.ids -split '[,;]') | Where-Object { $_.Trim() -and $_ -notmatch '^\s*(mechanic|inferred|wiki)' }).Count
  $base[$n] = @($x.g, (& $clean $x.why), $nsrc)
}
$adj = [ordered]@{}
foreach ($s in $surv) {
  $list = @(); $seen = @{}
  foreach ($x in ($r | Where-Object { $_.src -notlike 'baseline*' -and $_.sec -eq $s })) {
    $n = $x.PSObject.Properties['item'].Value; if ($seen[$n]) { continue }; $seen[$n] = 1
    $note = [regex]::Match([string]$x.dir, '\(([^)]+)\)').Groups[1].Value -replace '^\s*(only )?with\s+', ''
    if ($note -match 'content\.js|general') { $note = '' }
    $basis = if ([string]$x.basis -match '^sourced') { 's' } else { 'i' }
    # reconcile with the baseline scale. "up" rows never sit below the general grade and "down" rows never at/above it;
    # anything else (core, neutral, contested) keeps the researched grade as-is. Contested rows get direction "x".
    $ord = "SABCD"; $g = $x.g; $bg = if ($base.Contains($n)) { $base[$n][0] } else { $null }
    $dirc = if ([string]$x.dir -match 'contested|disputed|split') { 'x' } elseif ([string]$x.dir -match '^\s*up') { 'u' } elseif ([string]$x.dir -match '^\s*down') { 'd' } else { 'c' }
    # grades stay as researched; tools\reconcile_survivors.ps1 aligns them with the final general grades
    $list += , @($n, $g, (& $clean $x.why), $basis, $note, $dirc)
  }
  $adj[$s] = $list
}
$json = @{ base = $base; surv = $adj } | ConvertTo-Json -Depth 5 -Compress
$hdr = "// Item grades. base[name] = [grade, why, number of rankings behind the grade]; surv[survivor] = [[item, grade, why, basis s=sourced/i=inferred, loadout note], ...]`n// Generated from research\synth\*.md by tools\synth_to_items.ps1 on $(Get-Date -Format yyyy-MM-dd), then edited by hand.`n"
[IO.File]::WriteAllText($Out, $hdr + "const ITEMDATA = " + $json + ";`n", (New-Object Text.UTF8Encoding $false))
"base $($base.Count); survivors " + (($adj.Keys | ForEach-Object { "$_=$($adj[$_].Count)" }) -join ', ')
