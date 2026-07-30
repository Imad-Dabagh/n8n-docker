Set-Location "$PSScriptRoot\.."

$timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$backupDir = ".\backups"

if (!(Test-Path $backupDir)) {
    New-Item -ItemType Directory -Path $backupDir | Out-Null
}

Compress-Archive `
    -Path .\docker-compose.yml, .\.env.example, .\README.md, .\n8n_data `
    -DestinationPath "$backupDir\n8n_$timestamp.zip"

Write-Host ""
Write-Host "Backup created:"
Write-Host "$backupDir\n8n_$timestamp.zip" -ForegroundColor Green