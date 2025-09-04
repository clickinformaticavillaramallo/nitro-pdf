# run-nitro-pdf.ps1
$baseUrl   = "https://github.com/clickinformaticavillaramallo/nitro-pdf/releases/download/1"
$installer = "$env:TEMP\Nitro_Pro_14.17.2.29.exe"
$regFile   = "$env:TEMP\Idioma.reg"

Write-Host "[*] Descargando Nitro PDF..." -ForegroundColor Yellow
Invoke-WebRequest -Uri "$baseUrl/Nitro_Pro_14.17.2.29.exe" -OutFile $installer -UseBasicParsing
Invoke-WebRequest -Uri "$baseUrl/Idioma.reg" -OutFile $regFile -UseBasicParsing

Unblock-File -Path $installer, $regFile

Write-Host "[*] Instalando Nitro PDF..." -ForegroundColor Cyan
Start-Process $installer -ArgumentList "/quiet" -Wait

Write-Host "[*] Aplicando idioma..." -ForegroundColor Green
regedit.exe /s $regFile

Write-Host "[+] Nitro PDF instalado y idioma aplicado." -ForegroundColor Green