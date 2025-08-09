# TEST CONFIGURAZIONE EMAILJS
Write-Host "TEST CONFIGURAZIONE EMAILJS EDIL GAMAL" -ForegroundColor Cyan
Write-Host "=" * 50

Write-Host "`nVERIFICA FILE .env:" -ForegroundColor Yellow
if (Test-Path ".env") {
    Write-Host "✅ File .env trovato" -ForegroundColor Green
    $envContent = Get-Content ".env"
    foreach ($line in $envContent) {
        if ($line -like "*EMAILJS*") {
            if ($line -like "*your_*") {
                Write-Host "❌ $line (DA CONFIGURARE)" -ForegroundColor Red
            } else {
                Write-Host "✅ $line" -ForegroundColor Green
            }
        }
    }
} else {
    Write-Host "❌ File .env non trovato" -ForegroundColor Red
}

Write-Host "`nVERIFICA SERVIZIO EMAILJS:" -ForegroundColor Yellow
$serviceConfigured = $false
if (Test-Path ".env") {
    $envContent = Get-Content ".env" -Raw
    if ($envContent -match "service_9dw7z9a") {
        Write-Host "✅ Service ID configurato: service_9dw7z9a" -ForegroundColor Green
        $serviceConfigured = $true
    }
}

Write-Host "`nVERIFICA CODICE EMAILJS:" -ForegroundColor Yellow
if (Test-Path "src\services\emailService.ts") {
    Write-Host "✅ File emailService.ts trovato" -ForegroundColor Green
    $emailServiceContent = Get-Content "src\services\emailService.ts" -Raw
    if ($emailServiceContent -match "emailjs\.send") {
        Write-Host "✅ Funzione sendEmail configurata" -ForegroundColor Green
    }
} else {
    Write-Host "❌ File emailService.ts non trovato" -ForegroundColor Red
}

Write-Host "`nSTATUS CONFIGURAZIONE:" -ForegroundColor Cyan
if ($serviceConfigured) {
    Write-Host "✅ Service ID: service_9dw7z9a configurato" -ForegroundColor Green
} else {
    Write-Host "❌ Service ID non configurato" -ForegroundColor Red
}

Write-Host "`nPROSSIMI PASSI:" -ForegroundColor Yellow
Write-Host "1. Vai su https://dashboard.emailjs.com/"
Write-Host "2. Ottieni la Public Key"
Write-Host "3. Crea un Template"
Write-Host "4. Aggiorna il file .env"
Write-Host "5. Testa il modulo contatti"

Write-Host "`nPer avviare il server di sviluppo:"
Write-Host "npm run dev" -ForegroundColor Green