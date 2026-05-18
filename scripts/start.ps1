$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$BackendDir = Join-Path $Root "oa-backend"
$FrontendDir = Join-Path $Root "oa-frontend"

Write-Host "============================================"
Write-Host "       Campus OA - Start"
Write-Host "============================================"
Write-Host ""

function HasCmd($name) {
    return $null -ne (Get-Command $name -ErrorAction SilentlyContinue)
}

if (-not (HasCmd java)) { throw "Java not found. Install JDK 17+" }
if (-not (HasCmd mvn)) { throw "Maven not found. Add mvn to PATH" }
if (-not (HasCmd node)) { throw "Node.js not found" }
if (-not (HasCmd npm)) { throw "npm not found" }
if (-not (Test-Path (Join-Path $BackendDir "pom.xml"))) { throw "oa-backend missing" }
if (-not (Test-Path (Join-Path $FrontendDir "package.json"))) { throw "oa-frontend missing" }

$nodeModules = Join-Path $FrontendDir "node_modules"
if (-not (Test-Path $nodeModules)) {
    Write-Host "[1/3] npm install (first run)..."
    Push-Location $FrontendDir
    & npm install
    if ($LASTEXITCODE -ne 0) { Pop-Location; throw "npm install failed" }
    Pop-Location
    Write-Host "      done"
}
else {
    Write-Host "[1/3] frontend deps ok"
}

Write-Host "[2/3] starting backend..."
$backendCmd = "cd /d `"$BackendDir`" && mvn spring-boot:run"
Start-Process -FilePath "cmd.exe" -ArgumentList "/k", $backendCmd

Write-Host "      waiting for backend..."
$ready = $false
for ($i = 0; $i -lt 45; $i++) {
    try {
        $r = Invoke-WebRequest -Uri "http://localhost:8888/api/user/test" -UseBasicParsing -TimeoutSec 2
        if ($r.StatusCode -eq 200) {
            $ready = $true
            break
        }
    }
    catch {
        # still starting
    }
    Start-Sleep -Seconds 2
}

if ($ready) {
    Write-Host "      backend ready"
}
else {
    Write-Host "      backend may still be starting..."
}

Write-Host "[3/3] starting frontend..."
$frontendCmd = "cd /d `"$FrontendDir`" && npm run dev"
Start-Process -FilePath "cmd.exe" -ArgumentList "/k", $frontendCmd

Start-Sleep -Seconds 3
Start-Process "http://localhost:3000"

Write-Host ""
Write-Host "============================================"
Write-Host "  Started"
Write-Host "  Frontend: http://localhost:3000"
Write-Host "  Backend:  http://localhost:8888"
Write-Host "  Login:    admin / 123456"
Write-Host "  Stop:     run stop script"
Write-Host "============================================"
