Set-Location "$PSScriptRoot\.."

Write-Host "Starting n8n..." -ForegroundColor Green

docker compose up -d

docker ps