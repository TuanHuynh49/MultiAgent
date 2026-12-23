# ==============================================================
# MultiApiAssistant - 1-Line Windows Launcher
# Thay YOUR_USERNAME/YOUR_REPO bang ten GitHub cua ban
# ==============================================================
$ErrorActionPreference = "Stop"

$Repo = "TuanHuynh49/MultiAgent"
$DownloadUrl = "https://github.com/$Repo/releases/latest/download/MultiApiAssistant.exe"
$InstallDir = Join-Path $env:TEMP "MultiApiAssistant"
$ExePath = Join-Path $InstallDir "MultiApiAssistant.exe"

Write-Host "[MultiApiAssistant] Dang tai ban moi nhat..." -ForegroundColor Cyan

# Tat ban cu neu dang chay
Get-Process -Name "MultiApiAssistant" -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 300

New-Item -ItemType Directory -Path $InstallDir -Force | Out-Null
Invoke-WebRequest -Uri $DownloadUrl -OutFile $ExePath -UseBasicParsing

Write-Host "[MultiApiAssistant] Tai xong! Dang khoi dong ngam duoi khay he thong..." -ForegroundColor Green

if ($env:MULTI_API_KEY) {
    Start-Process -FilePath $ExePath -ArgumentList "--key", $env:MULTI_API_KEY
} else {
    Start-Process -FilePath $ExePath
}

Write-Host "[MultiApiAssistant] Da san sang! (PrtSc/Alt+S: Chup man hinh | Alt+C: Xem dap an | Alt+H: An chu M | Alt+Q: Thoat)" -ForegroundColor Yellow
