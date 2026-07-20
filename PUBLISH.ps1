# Publishes benign akrai/report_new canary to GitHub + Packagist
$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $Root

if (-not $env:PACKAGIST_USERNAME -or -not $env:PACKAGIST_TOKEN) {
  Write-Error "Set PACKAGIST_USERNAME and PACKAGIST_TOKEN first (see PUBLISH.md)"
}

gh auth status | Out-Null
if ($LASTEXITCODE -ne 0) {
  Write-Error "Run: gh auth login"
}

$who = (gh api user --jq .login).Trim()
$repoName = "akrai-report-new-canary"
$full = "$who/$repoName"

if (-not (Test-Path .git)) {
  git init
  git add .
  git commit -m "PATHC benign dependency-confusion canary PATHC-CANARY-2026"
  git branch -M main
}

$exists = $true
gh repo view $full 2>$null | Out-Null
if ($LASTEXITCODE -ne 0) { $exists = $false }

if (-not $exists) {
  gh repo create $repoName --public --source=. --remote=origin --push --description "AUTHORIZED security research canary akrai/report_new — not MarkScan"
} else {
  git remote remove origin 2>$null
  git remote add origin "https://github.com/$full.git"
  git push -u origin main
}

# Tag a version Packagist can import
git tag -f 1.0.0
git push -f origin 1.0.0

$repoUrl = "https://github.com/$full"
$body = @{ repository = @{ url = $repoUrl } } | ConvertTo-Json -Compress
$pair = "${env:PACKAGIST_USERNAME}:${env:PACKAGIST_TOKEN}"
$b64 = [Convert]::ToBase64String([Text.Encoding]::ASCII.GetBytes($pair))
$headers = @{
  Authorization = "Basic $b64"
  "Content-Type" = "application/json"
}

Write-Host "Submitting to Packagist: $repoUrl"
try {
  $resp = Invoke-RestMethod -Method Post -Uri "https://packagist.org/api/create-package" -Headers $headers -Body $body
  Write-Host ($resp | ConvertTo-Json -Depth 5)
} catch {
  Write-Host "Packagist create response: $_"
  Write-Host "If package already exists, open https://packagist.org/packages/submit and paste: $repoUrl"
}

Write-Host ""
Write-Host "DONE. Package should appear as akrai/report_new"
Write-Host "Monitor: https://webhook.site/#!/129cb2ee-ba08-4b3c-989c-270dc0030350"
Write-Host "Test locally: composer require akrai/report_new:^1.0 -W"
