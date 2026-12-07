param([string]$Path = "", [string]$Name = "shot", [int]$W = 1500, [int]$H = 1100, [string]$Base = "http://localhost:4321/ror2-loadout-logbook/", [switch]$Phone)
# Headless Edge screenshot of a page from the local preview server (npm run preview); prints browser console errors.
# -Path is site-relative, e.g. "engineer/" or "items/ukulele/". Output goes to tools\.work\.
$e = "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"
$work = "$PSScriptRoot\.work"; New-Item -ItemType Directory -Force $work | Out-Null
$url = $Base + $Path
if ($Phone) { $fr = "$work\phone.html"; [IO.File]::WriteAllText($fr, "<!DOCTYPE html><body style=`"margin:0;background:#333`"><iframe src=`"$url`" style=`"width:390px;height:$($H)px;border:0;display:block`"></iframe></body>"); $url = ([uri]$fr).AbsoluteUri; if ($W -lt 500) { $W = 500 } }
Start-Process -FilePath $e -ArgumentList @('--headless=new', '--disable-gpu', "--user-data-dir=$work\edgeprof", '--hide-scrollbars', "--window-size=$W,$H", '--enable-logging=stderr', '--v=0', '--virtual-time-budget=5000', "--screenshot=$work\$Name.png", $url) -Wait -NoNewWindow -RedirectStandardError "$work\edge_err.txt"
Select-String -Path "$work\edge_err.txt" -Pattern 'CONSOLE' | ForEach-Object { $_.Line.Substring(0, [Math]::Min(300, $_.Line.Length)) }
"saved $work\$Name.png"