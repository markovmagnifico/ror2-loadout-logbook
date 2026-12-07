param([Parameter(Mandatory)][string]$Id, [string]$Dir = "$PSScriptRoot\..\research\youtube")
# For tier-list videos with one chapter per item: collects every spoken tier call ("S tier", "in the A", "Ctier")
# inside each chapter's time range of the caption file and prints chapter -> calls, so the placement can be read off.
$info = Get-ChildItem $Dir -Filter "*_$Id.info.json" | Select-Object -First 1
$vtt = Get-ChildItem $Dir -Filter "*_$Id.en-orig.vtt" | Select-Object -First 1; if (-not $vtt) { $vtt = Get-ChildItem $Dir -Filter "*_$Id.en.vtt" | Select-Object -First 1 }
$j = Get-Content $info.FullName -Raw -Encoding UTF8 | ConvertFrom-Json
$sec = { param($s) $p = $s.Split(':'); [double]$p[0] * 3600 + [double]$p[1] * 60 + [double]($p[2] -replace ',', '.') }
$cues = @(); $cur = $null
foreach ($l in [IO.File]::ReadAllLines($vtt.FullName, [Text.Encoding]::UTF8)) {
  if ($l -match '^(\d\d:\d\d:\d\d\.\d+) -->') { $cur = [pscustomobject]@{ t = (& $sec $Matches[1]); x = '' }; $cues += $cur; continue }
  if ($cur -and $l.Trim() -and $l -notmatch '^(WEBVTT|Kind:|Language:)') { $cur.x += ' ' + ($l -replace '<[^>]+>', '') }
}
$rx = '(?i)\b([SABCDF])[\s-]?tier\b|\btier ([SABCDF])\b|\b(?:in|into) (?:the |an? )?([SABCDF])\b(?! (?:lot|little|bit|couple))|\b([SABCDF])tier\b'
foreach ($c in $j.chapters) {
  $txt = (($cues | Where-Object { $_.t -ge $c.start_time -and $_.t -lt $c.end_time } | ForEach-Object x) -join ' ') -replace '\s+', ' '
  # auto-captions repeat each line; collapse exact repeats
  $calls = @([regex]::Matches($txt, $rx) | ForEach-Object { ($_.Groups[1].Value + $_.Groups[2].Value + $_.Groups[3].Value + $_.Groups[4].Value).ToUpper() })
  "{0}`t{1}" -f $c.title.Trim(), ($calls -join ' ')
}
