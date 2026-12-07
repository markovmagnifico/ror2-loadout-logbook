# Renders tools/preview.html to public/preview.png (1200x630), the image shown when the site link is pasted
# into Discord, Discourse, Slack etc. The site build publishes it at the site root.
$e = "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"
$work = "$PSScriptRoot\.work"; New-Item -ItemType Directory -Force $work | Out-Null
$url = ([uri](Resolve-Path "$PSScriptRoot\preview.html").Path).AbsoluteUri
$out = (Resolve-Path "$PSScriptRoot\..\public").Path + "\preview.png"
Start-Process -FilePath $e -ArgumentList @('--headless=new', '--disable-gpu', "--user-data-dir=$work\edgeprof", '--hide-scrollbars', '--allow-file-access-from-files', '--window-size=1200,630', '--virtual-time-budget=3000', "--screenshot=$out", $url) -Wait -NoNewWindow -RedirectStandardError "$work\edge_err.txt"
Add-Type -AssemblyName System.Drawing; $img = [Drawing.Image]::FromFile($out); "saved $out ($($img.Width)x$($img.Height), $([int]((Get-Item $out).Length/1KB)) KB)"; $img.Dispose()
