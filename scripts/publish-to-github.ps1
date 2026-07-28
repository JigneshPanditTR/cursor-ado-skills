# Requires gh auth switch -u jigneshpandyadev first
param(
    [string]$RepoName = "cursor-ado-skills"
)

$ErrorActionPreference = "Stop"
$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $repoRoot

$account = gh api user --jq .login 2>$null
if ($account -ne "jigneshpandyadev") {
    Write-Host "Current gh account: $account" -ForegroundColor Yellow
    Write-Host "Run: gh auth login" -ForegroundColor Yellow
    Write-Host "Then: gh auth switch -u jigneshpandyadev" -ForegroundColor Yellow
    exit 1
}

gh repo create $RepoName --public `
    --description "Cursor AI skills: PR generator and ADO summarize workflows with MCP" `
    --source=. `
    --remote=origin `
    --push

Write-Host "Published: https://github.com/jigneshpandyadev/$RepoName" -ForegroundColor Green
