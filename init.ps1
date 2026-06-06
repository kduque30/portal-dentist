# Script de Inicializacion de Entorno SDD y Proyecto Angular (PowerShell)

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "  Inicializando Entorno de Desarrollo   " -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan

# 1. Verificar Node.js y npm
$nodeTest = Get-Command node -ErrorAction SilentlyContinue
if (-not $nodeTest) {
    Write-Host "[ERROR] Node.js no esta instalado." -ForegroundColor Red
    Exit 1
}
Write-Host "[OK] Node.js detectado: $(node -v)" -ForegroundColor Green

# 2. Verificar dependencias de npm
if (-not (Test-Path "node_modules")) {
    Write-Host "[INFO] Instalando dependencias del proyecto..." -ForegroundColor Yellow
    npm install
} else {
    Write-Host "[OK] Carpeta node_modules detectada." -ForegroundColor Green
}

# 3. Validar archivos de la metodologia SDD
Write-Host "Verificando archivos de Spec Driven Development..." -ForegroundColor Cyan

if (Test-Path "feature_list.json") {
    Write-Host "  [OK] feature_list.json encontrado." -ForegroundColor Green
} else {
    Write-Host "  [ERROR] feature_list.json no existe." -ForegroundColor Red
    Exit 1
}

if (Test-Path "progress/current.md") {
    Write-Host "  [OK] progress/current.md encontrado." -ForegroundColor Green
} else {
    Write-Host "  [ERROR] progress/current.md no existe." -ForegroundColor Red
    Exit 1
}

if (Test-Path "specs/templates") {
    Write-Host "  [OK] specs/templates/ encontrado." -ForegroundColor Green
} else {
    Write-Host "  [ERROR] Carpetas de especificaciones no encontradas." -ForegroundColor Red
    Exit 1
}

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Inicializacion completada con exito!" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan
Exit 0
