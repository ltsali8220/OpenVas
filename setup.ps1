# OpenVAS (immauss/openvas) - Setup & Management Script

param(
    [switch]$Pull,
    [switch]$Down,
    [switch]$Logs,
    [switch]$Status,
    [switch]$Shell
)

$composeFile = "$PSScriptRoot\docker-compose.yml"

if ($Down) {
    Write-Host "[*] Stopping OpenVAS..." -ForegroundColor Yellow
    docker compose -f $composeFile down
    exit 0
}

if ($Logs) {
    Write-Host "[*] Streaming logs (Ctrl+C to stop)..." -ForegroundColor Cyan
    docker compose -f $composeFile logs -f openvas
    exit 0
}

if ($Status) {
    docker compose -f $composeFile ps
    exit 0
}

if ($Shell) {
    Write-Host "[*] Opening shell inside openvas container..." -ForegroundColor Cyan
    docker compose -f $composeFile exec openvas bash
    exit 0
}

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  OpenVAS Docker Environment - Setup" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan

if ($Pull) {
    Write-Host "[*] Pulling latest image..." -ForegroundColor Yellow
    docker compose -f $composeFile pull
}

Write-Host "[*] Starting OpenVAS container..." -ForegroundColor Yellow
docker compose -f $composeFile up -d

Write-Host ""
Write-Host "[*] Container started. Feed sync and initialization are running in the background." -ForegroundColor Yellow
Write-Host "    First startup typically takes 10-30 minutes for full NVT feed download." -ForegroundColor DarkGray
Write-Host ""
Write-Host "============================================" -ForegroundColor Green
Write-Host "  Access Details" -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Green
Write-Host ""
Write-Host "  Web UI:   http://localhost:8080" -ForegroundColor White
Write-Host "  GMP API:  localhost:9390" -ForegroundColor White
Write-Host "  Username: admin" -ForegroundColor White
Write-Host "  Password: admin" -ForegroundColor White
Write-Host ""
Write-Host "  Monitor startup progress:" -ForegroundColor Cyan
Write-Host "    .\setup.ps1 -Logs" -ForegroundColor White
Write-Host ""
Write-Host "  Open a shell inside the container:" -ForegroundColor Cyan
Write-Host "    .\setup.ps1 -Shell" -ForegroundColor White
Write-Host ""
Write-Host "  Stop everything:" -ForegroundColor Cyan
Write-Host "    .\setup.ps1 -Down" -ForegroundColor White
