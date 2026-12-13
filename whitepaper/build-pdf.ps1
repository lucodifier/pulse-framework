$ErrorActionPreference = "Stop"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$htmlPath = Join-Path $scriptDir "pulse-framework-whitepaper.html"
$pdfPath  = Join-Path $scriptDir "pulse-framework-whitepaper.pdf"

$chromePaths = @(
    "C:\Program Files\Google\Chrome\Application\chrome.exe",
    "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe",
    "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
)

$browser = $chromePaths | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $browser) {
    throw "Google Chrome ou Microsoft Edge não encontrado para geração do PDF."
}

$fileUri = "file:///" + ($htmlPath -replace "\\", "/")
Write-Host "Gerando PDF com: $browser"

$argsList = @(
    "--headless=new",
    "--disable-gpu",
    "--no-pdf-header-footer",
    "--print-to-pdf=`"$pdfPath`"",
    "`"$fileUri`""
)

Start-Process -FilePath $browser -ArgumentList $argsList -Wait -NoNewWindow

if (-not (Test-Path $pdfPath)) {
    throw "Falha ao gerar o PDF em $pdfPath"
}

$sizeKB = [math]::Round((Get-Item $pdfPath).Length / 1KB, 1)
Write-Host "PDF gerado com sucesso: $pdfPath ($sizeKB KB)"
