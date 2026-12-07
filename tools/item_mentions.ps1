param(
  [Parameter(Mandatory)][string]$File,          # a transcript or thread text file
  [string]$Names = "$PSScriptRoot\.work\item_names.txt",
  [int]$Context = 160, [int]$PerItem = 3
)
# Lists item/equipment mentions in a text with surrounding context, most-mentioned first.
# Auto-captions are lowercase and unpunctuated, so matching ignores case and apostrophes.
$text = [IO.File]::ReadAllText($File)
$body = $text.Substring([Math]::Max(0, $text.IndexOf('--- Transcript ---')))
$norm = ($body -replace "[’']", '')
$out = foreach ($n in (Get-Content $Names -Encoding UTF8)) {
  if ($n -match '^(EQUIPMENT_|Item Scrap|Disabled|Junk|Pearl)$' -or $n.Length -lt 5) { continue }
  $pat = [regex]::Escape(($n -replace "[’']", '')) -replace '\\ ', '\s+' -replace '-', '[-\s]?'
  $ms = [regex]::Matches($norm, $pat, 'IgnoreCase')
  if ($ms.Count) {
    [pscustomobject]@{ Item = $n; Count = $ms.Count; Snips = ($ms | Select-Object -First $PerItem | ForEach-Object {
      $s = [Math]::Max(0, $_.Index - $Context); '... ' + ($norm.Substring($s, [Math]::Min($norm.Length - $s, 2 * $Context + $_.Length)) -replace '\s+', ' ') + ' ...' }) }
  }
}
$out | Sort-Object Count -Descending | ForEach-Object { "## $($_.Item) (x$($_.Count))"; $_.Snips; "" }
