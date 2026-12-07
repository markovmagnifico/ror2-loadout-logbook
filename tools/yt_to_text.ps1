param([string]$Dir = "$PSScriptRoot\..\research\youtube")
# Turns yt-dlp caption files (.vtt) + metadata (.info.json) into one readable .txt per video, with a header,
# and prints an index line per video. Rolling auto-captions repeat lines; consecutive duplicates are dropped.
$utf8 = New-Object Text.UTF8Encoding $false
Get-ChildItem $Dir -Filter *.info.json | ForEach-Object {
  $base = $_.FullName -replace '\.info\.json$', ''
  $j = Get-Content $_.FullName -Raw -Encoding UTF8 | ConvertFrom-Json
  $vtt = @(Get-ChildItem "$base.en-orig.vtt", "$base.en.vtt" -ErrorAction SilentlyContinue)[0]
  $lines = @()
  if ($vtt) {
    $prev = ""
    foreach ($l in [IO.File]::ReadAllLines($vtt.FullName, $utf8)) {
      if ($l -match '^(WEBVTT|Kind:|Language:|NOTE)' -or $l -match '-->' -or -not $l.Trim()) { continue }
      $t = ($l -replace '<[^>]+>', '').Trim()
      if ($t -and $t -ne $prev) { $lines += $t; $prev = $t }
    }
  }
  # wrap into ~paragraphs of 12 caption lines for readability
  $paras = for ($i = 0; $i -lt $lines.Count; $i += 12) { ($lines[$i..([Math]::Min($i + 11, $lines.Count - 1))] -join ' ') }
  $date = if ($j.upload_date) { "{0}-{1}-{2}" -f $j.upload_date.Substring(0,4), $j.upload_date.Substring(4,2), $j.upload_date.Substring(6,2) } else { "?" }
  $hdr = "Title: $($j.title)`nChannel: $($j.channel)`nURL: $($j.webpage_url)`nUploaded: $date   Views: $($j.view_count)   Length: $([math]::Round($j.duration/60)) min`nCaptions: $(if ($vtt) { if ($vtt.Name -like '*en-orig*') { 'auto/original' } else { 'en' } } else { 'NONE' })`n`nDescription:`n$($j.description)`n`n--- Transcript ---`n"
  [IO.File]::WriteAllText("$base.txt", $hdr + ($paras -join "`n`n"), $utf8)
  "{0} | {1} | {2} | {3} views | {4}" -f $date, $j.channel, $j.title, $j.view_count, $(if ($vtt) { "transcript" } else { "no captions" })
}
