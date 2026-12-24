# ==============================================================
# MultiApiAssistant - 1-Line Windows Launcher
# ==============================================================
$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$Repo = "TuanHuynh49/MultiAgent"
$DownloadUrl = "https://github.com/$Repo/releases/latest/download/MultiApiAssistant.exe"
$InstallDir = Join-Path $env:TEMP "MultiApiAssistant"
$ExePath = Join-Path $InstallDir "MultiApiAssistant.exe"

Write-Host "[MultiApiAssistant] Dang tai ban moi nhat..." -ForegroundColor Cyan

# Tat ban cu neu dang chay
Get-Process -Name "MultiApiAssistant" -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 300

New-Item -ItemType Directory -Path $InstallDir -Force | Out-Null

# Uu tien curl.exe (co san tren Windows 10/11, tai nhanh & on dinh hon Invoke-WebRequest)
if (Get-Command curl.exe -ErrorAction SilentlyContinue) {
    & curl.exe -fL --retry 3 --retry-delay 2 $DownloadUrl -o $ExePath
    if ($LASTEXITCODE -ne 0) {
        throw "Tai file that bai voi curl.exe (exit code $LASTEXITCODE)."
    }
} else {
    $ProgressPreference = 'SilentlyContinue'
    Invoke-WebRequest -Uri $DownloadUrl -OutFile $ExePath -UseBasicParsing
}

Write-Host "[MultiApiAssistant] Tai xong! Dang khoi dong ngam duoi khay he thong..." -ForegroundColor Green

if ($env:MULTI_API_KEY) {
    Start-Process -FilePath $ExePath -ArgumentList "--key", $env:MULTI_API_KEY
} else {
    Start-Process -FilePath $ExePath
}

Write-Host "[MultiApiAssistant] Da san sang! (PrtSc/Alt+S: Chup man hinh | Alt+C: Xem dap an | Alt+H: An chu M | Alt+Q: Thoat)" -ForegroundColor Yellow
