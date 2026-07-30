Set-Location "$PSScriptRoot\.."

Write-Host "Restarting n8n..." -ForegroundColor Cyan

docker compose down
docker compose up -d

docker ps