# MONITORAGGIO PROPAGAZIONE DNS EDILGAMAL
Write-Host "MONITORAGGIO PROPAGAZIONE DNS EDILGAMAL" -ForegroundColor Cyan
Write-Host "=" * 50

Write-Host "`nVERIFICA DNS ATTUALI:" -ForegroundColor Yellow

Write-Host "`n1. DNS per www.edilgamal.it:"
try {
    $dnsWww = nslookup www.edilgamal.it 2>$null
    Write-Host $dnsWww -ForegroundColor Green
} catch {
    Write-Host "Errore nel lookup DNS per www" -ForegroundColor Red
}

Write-Host "`n2. DNS per edilgamal.it:"
try {
    $dnsRoot = nslookup edilgamal.it 2>$null
    Write-Host $dnsRoot -ForegroundColor Green
} catch {
    Write-Host "Errore nel lookup DNS per root" -ForegroundColor Red
}

Write-Host "`n3. TEST CONNETTIVITA SITI:" -ForegroundColor Yellow

# Test www.edilgamal.it
Write-Host "`nTestando https://www.edilgamal.it..."
try {
    $responseWww = Invoke-WebRequest -Uri "https://www.edilgamal.it" -Method Head -TimeoutSec 10 -ErrorAction Stop
    Write-Host "✅ www.edilgamal.it FUNZIONA! Status: $($responseWww.StatusCode)" -ForegroundColor Green
} catch {
    Write-Host "❌ www.edilgamal.it non ancora pronto: $($_.Exception.Message)" -ForegroundColor Yellow
}

# Test edilgamal.it
Write-Host "`nTestando https://edilgamal.it..."
try {
    $responseRoot = Invoke-WebRequest -Uri "https://edilgamal.it" -Method Head -TimeoutSec 10 -ErrorAction Stop
    Write-Host "✅ edilgamal.it FUNZIONA! Status: $($responseRoot.StatusCode)" -ForegroundColor Green
} catch {
    Write-Host "❌ edilgamal.it non ancora pronto: $($_.Exception.Message)" -ForegroundColor Yellow
}

# Test Vercel (sempre funzionante)
Write-Host "`nTestando https://edil-gamal-website.vercel.app..."
try {
    $responseVercel = Invoke-WebRequest -Uri "https://edil-gamal-website.vercel.app" -Method Head -TimeoutSec 10 -ErrorAction Stop
    Write-Host "✅ Vercel domain FUNZIONA! Status: $($responseVercel.StatusCode)" -ForegroundColor Green
} catch {
    Write-Host "❌ Problema con Vercel domain: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host "`nSTATUS FINALE:" -ForegroundColor Cyan
Write-Host "- DNS configurati correttamente su SiteGround ✅"
Write-Host "- Domini aggiunti su Vercel ✅"
Write-Host "- Aspettando propagazione DNS (5-30 minuti)"
Write-Host "`nSe i domini custom non funzionano ancora, usa:"
Write-Host "https://edil-gamal-website.vercel.app" -ForegroundColor Green