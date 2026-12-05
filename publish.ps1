# Publishes this wiki to https://github.com/Dekxisosta/camellia-wiki
# Run in PowerShell:  .\publish.ps1   (optional message:  .\publish.ps1 "my message")

param([string]$Message = "Update wiki")

$ErrorActionPreference = "Stop"
$RepoUrl = "https://github.com/Dekxisosta/camellia-wiki.git"
$RepoSlug = "Dekxisosta/camellia-wiki"
$Branch = "main"

Set-Location $PSScriptRoot

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  Write-Host "Git is not installed. Install it from https://git-scm.com and try again."
  exit 1
}

if (-not (Test-Path ".git")) { git init }

git add -A
git diff --cached --quiet
if ($LASTEXITCODE -ne 0) {
  git commit -m $Message
} else {
  Write-Host "Nothing new to commit."
}

git branch -M $Branch

git remote get-url origin 2>$null
if ($LASTEXITCODE -eq 0) { git remote set-url origin $RepoUrl } else { git remote add origin $RepoUrl }

git push -u origin $Branch

if ((Get-Command gh -ErrorAction SilentlyContinue)) {
  gh auth status 2>$null
  if ($LASTEXITCODE -eq 0) {
    gh api -X POST "repos/$RepoSlug/pages" -f "source[branch]=$Branch" -f "source[path]=/" 2>$null | Out-Null
    if ($LASTEXITCODE -eq 0) { Write-Host "GitHub Pages enabled." } else { Write-Host "GitHub Pages was already enabled, or could not be enabled automatically." }
  }
} else {
  Write-Host ""
  Write-Host "Next step: on GitHub open Settings > Pages, choose 'Deploy from a branch',"
  Write-Host "pick '$Branch' and '/ (root)', then save."
}

Write-Host ""
Write-Host "Done. Your site will be at: https://Dekxisosta.github.io/camellia-wiki/"
