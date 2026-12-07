param(
  [string]$SteamDir = "C:\Program Files (x86)\Steam",
  [switch]$Record   # store the current build as the one the site reflects
)
# Has the game been patched since the site's data was extracted?
# Compares Steam's build id for Risk of Rain 2 (app 632360) with gamedata\game_build.txt.
$root = $PSScriptRoot; $mf = "$SteamDir\steamapps\appmanifest_632360.acf"; $rec = "$root\gamedata\game_build.txt"
if (-not (Test-Path $mf)) { "Steam manifest not found: $mf"; exit 1 }
$m = Get-Content $mf -Raw
$build = [regex]::Match($m, '"buildid"\s+"(\d+)"').Groups[1].Value
$when = [DateTimeOffset]::FromUnixTimeSeconds([long][regex]::Match($m, '"LastUpdated"\s+"(\d+)"').Groups[1].Value).LocalDateTime
if ($Record) { "$build`t$($when.ToString('yyyy-MM-dd'))" | Set-Content $rec -Encoding ascii; "recorded build $build ($($when.ToString('yyyy-MM-dd')))"; exit 0 }
if (-not (Test-Path $rec)) { "No recorded build yet. Run .\check-patch.ps1 -Record after the next update-from-game."; exit 0 }
$old = (Get-Content $rec -Raw).Trim() -split "`t"
if ($old[0] -eq $build) { "Up to date: game build $build (installed $($when.ToString('yyyy-MM-dd'))) matches the site's data."; exit 0 }
"PATCHED: game build $build (installed $($when.ToString('yyyy-MM-dd'))) differs from the site's build $($old[0]) ($($old[1]))."
"Next: .\update-from-game.ps1, .\tools\export-site-data.ps1, then 'git diff --stat gamedata' to see what changed; re-grade affected skills/items, .\check-patch.ps1 -Record, then commit and push (the site redeploys itself)."
exit 2
