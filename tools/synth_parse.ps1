param([string]$Dir = "$PSScriptRoot\..\research\synth", [string]$Out = "$PSScriptRoot\.work\synth_rows.json")
# Parses the research agents' markdown tables (research\synth\*.md) into flat rows for review/merging.
# survivors_*.md: "## <Survivor>" sections with | Item | Grade | Direction | Why | Basis | Sources |
# baseline.md   : "## <Category>" sections with | Item | Grade | Why | Confidence | Sources |
$rows = @()
foreach ($f in Get-ChildItem $Dir -Filter *.md) {
  $kind = if ($f.Name -like 'baseline*') { 'base' } else { 'surv' }
  $sec = $null
  foreach ($line in [IO.File]::ReadAllLines($f.FullName, [Text.Encoding]::UTF8)) {
    if ($line -match '^##\s+(.+?)\s*$') { $sec = $Matches[1].Trim(); continue }
    if ($line -notmatch '^\|' -or $line -match '^\|\s*-' -or $line -match '^\|\s*(Item|id)\s*\|') { continue }
    $c = @($line.Trim().Trim('|').Split('|') | ForEach-Object { $_.Trim() })
    if ($c.Count -lt 4 -or $c[1] -notmatch '^[SABCD]') { continue }
    $names = $c[0] -replace '\*\*', '' -replace '\s*\((equipment|lunar equipment)\)\s*$', ''
    foreach ($n in ($names -split '\s+/\s+')) {
      $n = $n.Trim() -replace '^Equipment:\s*', '' -replace '\s*\((equipment|lunar equipment|equip|CDR)\)\s*$', ''
      if ($kind -eq 'base') { $rows += [pscustomobject]@{ src = $f.Name; sec = $sec; item = $n; g = $c[1].Substring(0,1); dir = ''; why = $c[2]; basis = $c[3]; ids = $c[4] } }
      else { $rows += [pscustomobject]@{ src = $f.Name; sec = $sec; item = $n; g = $c[1].Substring(0,1); dir = $c[2]; why = $c[3]; basis = $c[4]; ids = $(if ($c.Count -gt 5) { $c[5] }) } }
    }
  }
}
$rows | ConvertTo-Json -Depth 3 | Out-File $Out -Encoding utf8
"rows: $($rows.Count)"; $rows | Group-Object src, sec | Select-Object Count, Name | Format-Table -AutoSize | Out-String -Width 200
