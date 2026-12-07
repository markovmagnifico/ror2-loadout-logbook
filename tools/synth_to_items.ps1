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
  $base[$n] = @($x.g, (& $clean $x.why), (& $conf $x.basis))
}
$adj = [ordered]@{}
foreach ($s in $surv) {
  $list = @(); $seen = @{}
  foreach ($x in ($r | Where-Object { $_.src -notlike 'baseline*' -and $_.sec -eq $s })) {
    $n = $x.PSObject.Properties['item'].Value; if ($seen[$n]) { continue }; $seen[$n] = 1
    $note = [regex]::Match([string]$x.dir, '\(([^)]+)\)').Groups[1].Value -replace '^\s*(only )?with\s+', ''
    if ($note -match 'content\.js|general') { $note = '' }
    $basis = if ([string]$x.basis -match '^sourced') { 's' } else { 'i' }
    # reconcile with the baseline scale: the survivor research's direction wins over its raw letter
    $ord = "SABCD"; $g = $x.g; $bg = if ($base.Contains($n)) { $base[$n][0] } else { $null }
    $dirc = if ([string]$x.dir -match '^\s*up') { 'u' } elseif ([string]$x.dir -match '^\s*down') { 'd' } else { 'c' }
    if ($bg) {
      $gi = $ord.IndexOf($g); $bi = $ord.IndexOf($bg)
      if ($dirc -eq 'u') { if ($gi -ge $bi) { $gi = [Math]::Max(0, $bi - 1) } }
      elseif ($dirc -eq 'd') { if ($gi -le $bi) { $gi = [Math]::Min(4, $bi + 1) } }
      else { $gi = [Math]::Min($gi, $bi) }
      $g = $ord[$gi].ToString()
    }
    $list += , @($n, $g, (& $clean $x.why), $basis, $note, $dirc)
  }
  $adj[$s] = $list
}
$json = @{ base = $base; surv = $adj } | ConvertTo-Json -Depth 5 -Compress
$hdr = "// Item grades. base[name] = [grade, why, confidence h/m/l]; surv[survivor] = [[item, grade, why, basis s=sourced/i=inferred, loadout note], ...]`n// Generated from research\synth\*.md by tools\synth_to_items.ps1 on $(Get-Date -Format yyyy-MM-dd), then edited by hand.`n"
[IO.File]::WriteAllText($Out, $hdr + "const ITEMDATA = " + $json + ";`n", (New-Object Text.UTF8Encoding $false))
"base $($base.Count); survivors " + (($adj.Keys | ForEach-Object { "$_=$($adj[$_].Count)" }) -join ', ')
