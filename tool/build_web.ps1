param(
    [switch]$Deploy
)

$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path $PSScriptRoot -Parent

Push-Location $projectRoot
try {
    Write-Host 'Compilando Flutter Web (WASM + fallback JS)...' -ForegroundColor Cyan

    flutter build web `
        --release `
        --wasm `
        --no-web-resources-cdn `
        --optimization-level=4 `
        --no-source-maps

    if ($LASTEXITCODE -ne 0) {
        throw "flutter build web terminó con código $LASTEXITCODE"
    }

    if ($Deploy) {
        Write-Host 'Desplegando en Firebase Hosting...' -ForegroundColor Cyan
        firebase deploy --only hosting
        if ($LASTEXITCODE -ne 0) {
            throw "firebase deploy terminó con código $LASTEXITCODE"
        }
    }

    Write-Host 'Build completado: build/web' -ForegroundColor Green
} finally {
    Pop-Location
}
