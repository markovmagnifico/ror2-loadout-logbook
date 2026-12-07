param([string]$Message = "Deploy")
# Builds the page and publishes it to GitHub Pages (the gh-pages branch of this repo's origin remote).
# The gh-pages branch only ever holds index.html (+ .nojekyll); it is force-pushed on every deploy.
$ErrorActionPreference = "Continue"   # git writes progress/warnings to stderr; failures are checked via $LASTEXITCODE
$root = $PSScriptRoot
Push-Location $root
try {
  $remote = git remote get-url origin; if (-not $remote) { throw "No 'origin' remote set" }
  $dirty = git status --porcelain
  if ($dirty) { Write-Warning "You have uncommitted changes; the deployed page will include them but main won't." }
  $sha = git rev-parse --short HEAD

  & "$root\build.ps1" -Out "$root\dist\index.html"; if (-not (Test-Path "$root\dist\index.html")) { throw "build failed" }

  $pub = Join-Path ([IO.Path]::GetTempPath()) ("ror2-pages-" + [guid]::NewGuid().ToString("N").Substring(0, 8))
  New-Item -ItemType Directory -Force $pub | Out-Null
  Copy-Item "$root\dist\index.html" "$pub\index.html"
  Copy-Item "$root\assets\preview.png" "$pub\preview.png"
  New-Item -ItemType File "$pub\.nojekyll" | Out-Null
  Push-Location $pub
  try {
    git init -q -b gh-pages; git config core.autocrlf false
    git add -A
    git -c user.name="$(git -C $root config user.name)" -c user.email="$(git -C $root config user.email)" commit -q -m "$Message ($sha)"
    git push -q --force $remote gh-pages 2>$null
    if ($LASTEXITCODE -ne 0) { throw "git push failed" }
  } finally { Pop-Location; Remove-Item -Recurse -Force $pub }

  $repo = gh repo view --json nameWithOwner -q .nameWithOwner
  $url = gh api "repos/$repo/pages" -q .html_url 2>$null
  "deployed $sha -> $(if ($url) { $url } else { 'gh-pages branch (enable Pages in repo settings)' })"
} finally { Pop-Location }
