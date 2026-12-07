param([Parameter(Mandatory)][string]$File, [int]$Before = 260, [string]$Names = "$PSScriptRoot\.work\item_names.txt")
# Prints every spoken tier call ("S tier", "goes in A", "Dtier") in a transcript with the item names mentioned
# just before it, so a human can read off each ranker's placement quickly.
$t = [IO.File]::ReadAllText((Resolve-Path $File), [Text.Encoding]::UTF8)
$i = $t.IndexOf('--- Transcript ---'); if ($i -ge 0) { $t = $t.Substring($i) }
$t = $t -replace '\s+', ' '
$names = Get-Content $Names -Encoding UTF8 | Where-Object { $_ -and $_ -notmatch 'Consumed|Scrap|^[A-Z_]+$' } | Sort-Object Length -Descending
$rx = '(?i)\b([SABCDF])[\s-]?tier\b|\btier ([SABCDF])\b|\b(?:goes|go|put (?:it|this|them)) (?:in|into|to) ([SABCDF])\b'
foreach ($m in [regex]::Matches($t, $rx)) {
  $g = ($m.Groups[1].Value + $m.Groups[2].Value + $m.Groups[3].Value).ToUpper()
  $s = [Math]::Max(0, $m.Index - $Before); $ctx = $t.Substring($s, $m.Index - $s)
  $hit = @($names | Where-Object { $ctx.IndexOf($_, [StringComparison]::OrdinalIgnoreCase) -ge 0 } | ForEach-Object { [pscustomobject]@{ n = $_; p = $ctx.LastIndexOf($_, [StringComparison]::OrdinalIgnoreCase) } } | Sort-Object p -Descending | Select-Object -First 2 | ForEach-Object n)
  "{0}`t{1}`t...{2}" -f $g, ($hit -join ' / '), $ctx.Substring([Math]::Max(0, $ctx.Length - 110))
}
