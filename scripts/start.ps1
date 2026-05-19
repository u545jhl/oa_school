$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$BackendDir = Join-Path $Root "oa-backend"
$FrontendDir = Join-Path $Root "oa-frontend"

Write-Host "============================================"
Write-Host "       校园 OA 系统 - 启动中"
Write-Host "============================================"
Write-Host ""

function HasCmd($name) {
    return $null -ne (Get-Command $name -ErrorAction SilentlyContinue)
}

function GetJavaVersion {
    try {
        $versionOutput = java -version 2>&1
        if ($versionOutput -match 'version "(\d+)\.') {
            return [int]$matches[1]
        }
    } catch { }
    return 0
}

if (-not (HasCmd java)) { throw "Java 未找到，请安装 JDK 21 或更高版本" }
$javaVer = GetJavaVersion
if ($javaVer -lt 21) { throw "Java 版本过低，需要 JDK 21+，当前版本: $javaVer" }
Write-Host "[检查] Java 版本: $javaVer - OK"

if (-not (HasCmd mvn)) { throw "Maven 未找到，请将 Maven 添加到 PATH" }
Write-Host "[检查] Maven - OK"

if (-not (HasCmd node)) { throw "Node.js 未找到" }
Write-Host "[检查] Node.js - OK"

if (-not (HasCmd npm)) { throw "npm 未找到" }
Write-Host "[检查] npm - OK"

if (-not (Test-Path (Join-Path $BackendDir "pom.xml"))) { throw "oa-backend 目录缺失" }
if (-not (Test-Path (Join-Path $FrontendDir "package.json"))) { throw "oa-frontend 目录缺失" }
Write-Host "[检查] 项目结构 - OK"
Write-Host ""

$nodeModules = Join-Path $FrontendDir "node_modules"
if (-not (Test-Path $nodeModules)) {
    Write-Host "[1/3] 首次运行，正在安装前端依赖..."
    Push-Location $FrontendDir
    & npm install
    if ($LASTEXITCODE -ne 0) { Pop-Location; throw "npm install 失败" }
    Pop-Location
    Write-Host "      前端依赖安装完成"
}
else {
    Write-Host "[1/3] 前端依赖已就绪"
}

Write-Host "[2/3] 正在启动后端服务..."
$backendCmd = "cd /d `"$BackendDir`" && mvn spring-boot:run"
Start-Process -FilePath "cmd.exe" -ArgumentList "/k", $backendCmd -WindowStyle Normal

Write-Host "      等待后端启动..."
$ready = $false
for ($i = 0; $i -lt 60; $i++) {
    try {
        $r = Invoke-WebRequest -Uri "http://localhost:8888/api/user/test" -UseBasicParsing -TimeoutSec 2
        if ($r.StatusCode -eq 200) {
            $ready = $true
            break
        }
    }
    catch {
        # 仍在启动中
    }
    Start-Sleep -Seconds 2
    Write-Host -NoNewline "."
}

Write-Host ""
if ($ready) {
    Write-Host "      后端服务已启动"
}
else {
    Write-Host "      后端可能仍在启动中，请稍后检查..."
}

Write-Host "[3/3] 正在启动前端服务..."
$frontendCmd = "cd /d `"$FrontendDir`" && npm run dev"
Start-Process -FilePath "cmd.exe" -ArgumentList "/k", $frontendCmd -WindowStyle Normal

Start-Sleep -Seconds 3
Start-Process "http://localhost:3000"

Write-Host ""
Write-Host "============================================"
Write-Host "  启动完成！"
Write-Host "  前端地址: http://localhost:3000"
Write-Host "  后端地址: http://localhost:8888"
Write-Host "  登录账号: admin / 123456"
Write-Host "  停止项目: 运行 停止项目.bat"
Write-Host "============================================"
