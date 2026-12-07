param([string]$InDir, [string]$OutFile)
# Read-only: extracts post + comment text from saved Reddit pages into one plain-text file.
Add-Type -AssemblyName System.Web
function Convert-Text([string]$html) {
  $s = $html -replace '(?i)<br\s*/?>', ' ' -replace '(?i)</p>', ' ' -replace '<[^>]+>', ''
  $s = [System.Web.HttpUtility]::HtmlDecode($s)
  return ($s -replace '\s+', ' ').Trim()
}
$sb = New-Object System.Text.StringBuilder
foreach ($f in Get-ChildItem $InDir -File -Filter *.htm* | Sort-Object Name) {
  $t = [IO.File]::ReadAllText($f.FullName)
  $title = [regex]::Match($t, '(?s)<title>(.*?)</title>').Groups[1].Value
  $postTag = [regex]::Match($t, '<shreddit-post\s([^>]*)>')
  $created = [regex]::Match($postTag.Groups[1].Value, 'created-timestamp="([^"]+)"').Groups[1].Value
  $pscore = [regex]::Match($postTag.Groups[1].Value, '\sscore="([^"]+)"').Groups[1].Value
  [void]$sb.AppendLine("`n==================== THREAD: $(Convert-Text $title)  [posted $($created.Substring(0, [Math]::Min(10,$created.Length))), score $pscore]")
  $firstComment = [regex]::Match($t, '<shreddit-comment\s')
  $limit = if ($firstComment.Success) { $firstComment.Index } else { $t.Length }
  $body = [regex]::Match($t.Substring(0, $limit), '(?s)post-rtjson-content[^>]*>(.*?)</div>')
  if ($body.Success) { [void]$sb.AppendLine("POST: " + (Convert-Text $body.Groups[1].Value)) }
  $tags = [regex]::Matches($t, '<shreddit-comment\s([^>]*)>')
  for ($i = 0; $i -lt $tags.Count; $i++) {
    $attrs = $tags[$i].Groups[1].Value
    $score = [regex]::Match($attrs, '\sscore="([^"]*)"').Groups[1].Value
    $depth = [regex]::Match($attrs, 'depth="([^"]*)"').Groups[1].Value
    $start = $tags[$i].Index + $tags[$i].Length
    $end = if ($i + 1 -lt $tags.Count) { $tags[$i + 1].Index } else { $t.Length }
    $seg = $t.Substring($start, $end - $start)
    $m = [regex]::Match($seg, '(?s)comment-rtjson-content[^>]*>(.*?)</div>')
    if (-not $m.Success) { continue }
    $d = 0; [void][int]::TryParse($depth, [ref]$d)
    [void]$sb.AppendLine(('  ' * $d) + "- [$score] " + (Convert-Text $m.Groups[1].Value))
  }
}
$sb.ToString() | Out-File $OutFile -Encoding utf8
"chars: $($sb.Length)"
