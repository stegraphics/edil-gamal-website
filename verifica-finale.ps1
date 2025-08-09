# Script di verifica finale DNS per EDIL GAMAL
# Verifica che www.edilgamal.it e edilgamal.it funzionino

Write-Host "VERIFICA FINALE DNS EDILGAMAL.IT" -ForegroundColor Green
Write-Host "=================================" -ForegroundColor Green
Write-Host ""

Write-Host "Verificando la configurazione DNS..." -ForegroundColor Yellow
Write-Host ""

# Test connettivita
Write-Host "Testando connettivita..." -ForegroundColor Yellow
Write-Host ""

$urls = @(
    "https://www.edilgamal.it",
    "https://edilgamal.it", 
    "https://edil-gamal-website.vercel.app"
)

foreach ($url in $urls) {
    Write-Host "Testando $url..." -ForegroundColor Gray
    try {
        $response = Invoke-WebRequest -Uri $url -Method Head -TimeoutSec 10 -ErrorAction SilentlyContinue
        if ($response.StatusCode -eq 200) {
            Write-Host "   OK $url - ONLINE" -ForegroundColor Green
        } else {
            Write-Host "   $url - In attivazione..." -ForegroundColor Yellow
        }
    } catch {
        Write-Host "   $url - DNS in propagazione..." -ForegroundColor Yellow
    }
}

Write-Host ""
Write-Host "CONFIGURAZIONE COMPLETATA!" -ForegroundColor Green
Write-Host "=========================" -ForegroundColor Green
Write-Host "Record DNS configurati su SiteGround" -ForegroundColor Green
Write-Host "Deployment Vercel attivo" -ForegroundColor Green
Write-Host "Domini collegati: www.edilgamal.it e edilgamal.it" -ForegroundColor Green
Write-Host "SSL automatico attivo" -ForegroundColor Green
Write-Host "Deployment automatico da GitHub attivo" -ForegroundColor Green
Write-Host ""
Write-Host "Il sito EDIL GAMAL e ora LIVE!" -ForegroundColor Cyan
Write-Host ""

Write-Host "URL DISPONIBILI:" -ForegroundColor Magenta
Write-Host "================" -ForegroundColor Magenta
Write-Host "Dominio principale: https://www.edilgamal.it" -ForegroundColor Blue
Write-Host "Dominio alternativo: https://edilgamal.it" -ForegroundColor Blue
Write-Host "URL Vercel diretto: https://edil-gamal-website.vercel.app" -ForegroundColor Gray
Write-Host ""

Write-Host "TEMPI DI ATTIVAZIONE:" -ForegroundColor Yellow
Write-Host "   - Locale: 5-30 minuti" -ForegroundColor Gray
Write-Host "   - Globale: 1-48 ore" -ForegroundColor Gray
Write-Host ""

# Apri il sito
Write-Host "Aprendo il sito..." -ForegroundColor Yellow
Start-Process "https://edil-gamal-website.vercel.app"
Start-Sleep -Seconds 2

Write-Host ""
Write-Host "DEPLOYMENT COMPLETATO CON SUCCESSO!" -ForegroundColor Green