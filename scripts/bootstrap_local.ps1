# bootstrap_local.ps1
# Creates the local project directory structure and initializes git if needed.
# Run from PowerShell.

$ErrorActionPreference = "Stop"

$ProjectRoot = "E:\Dev\ICT-Silver-Bullet-MT5-EA-FundedNext"

Write-Host "Project root: $ProjectRoot"

New-Item -ItemType Directory -Force -Path $ProjectRoot | Out-Null
Set-Location $ProjectRoot

$Directories = @(
    "src",
    "src\Indicators",
    "src\Utils",
    "docs",
    "backtests",
    "logs",
    "handoff",
    "scripts"
)

foreach ($Dir in $Directories) {
    New-Item -ItemType Directory -Force -Path (Join-Path $ProjectRoot $Dir) | Out-Null
}

if (-not (Test-Path ".git")) {
    git init
}

git status --short

Write-Host ""
Write-Host "Review files, then commit with:"
Write-Host 'git add .'
Write-Host 'git commit -m "chore: bootstrap ICT Silver Bullet MT5 EA project"'
