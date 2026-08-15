Set-Location "$PSScriptRoot\.."

Write-Host "Starting n8n and pgadmin..." -ForegroundColor Green

docker compose up -d

Write-Host ""
Write-Host "=============================================" -ForegroundColor Yellow
Write-Host " n8n interface:     http://localhost:5678" -ForegroundColor Cyan
Write-Host " pgAdmin interface: http://localhost:8080" -ForegroundColor Cyan
Write-Host "=============================================" -ForegroundColor Yellow
Write-Host ""

docker ps