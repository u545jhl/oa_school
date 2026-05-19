$ErrorActionPreference = "Continue"
$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$BackendDir = Join-Path $Root "oa-backend"
$FrontendDir = Join-Path $Root "oa-frontend"

Write-Host "============================================"
Write-Host "       Campus OA System - Starting"
Write-Host "============================================"
Write-Host ""

Write-Host "[1/3] Checking frontend dependencies..."
$nodeModules = Join-Path $FrontendDir "node_modules"
if (-not (Test-Path $nodeModules)) {
    Write-Host "      Installing npm packages (first run)..."
    Push-Location $FrontendDir
    npm install
    Pop-Location
    Write-Host "      Done"
} else {
    Write-Host "      OK"
}

Write-Host "[2/3] Starting backend..."
$backendCmd = "cd /d `"$BackendDir`" && mvn spring-boot:run"
Start-Process cmd.exe -ArgumentList "/k", $backendCmd

Write-Host "[3/3] Starting frontend..."
$frontendCmd = "cd /d `"$FrontendDir`" && npm run dev"
Start-Process cmd.exe -ArgumentList "/k", $frontendCmd

Start-Sleep -Seconds 5
Start-Process "http://localhost:3000"

Write-Host ""
Write-Host "============================================"
Write-Host "  Started!"
Write-Host "  Frontend: http://localhost:3000"
Write-Host "  Backend:  http://localhost:8888"
Write-Host "  Login:    admin / 123456"
Write-Host "============================================"
Write-Host ""
