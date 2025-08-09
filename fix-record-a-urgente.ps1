# FIX URGENTE RECORD A per edilgamal.it
Write-Host "FIX URGENTE RECORD A per edilgamal.it" -ForegroundColor Red
Write-Host "=" * 50

Write-Host "`nPROBLEMA IDENTIFICATO:" -ForegroundColor Yellow
Write-Host "edilgamal.it punta ancora a IP vecchi:"
Write-Host "- 35.214.182.30 (VECCHIO - DA RIMUOVERE)" -ForegroundColor Red
Write-Host "- 216.198.79.1 (VECCHIO - DA RIMUOVERE)" -ForegroundColor Red
Write-Host ""
Write-Host "DEVE puntare a: 76.76.19.61" -ForegroundColor Green

Write-Host "`nAZIONI DA FARE SU SITEGROUND:" -ForegroundColor Cyan
Write-Host "1. Vai su SiteGround -> Domini -> Gestisci Record DNS"
Write-Host "2. Trova TUTTI i record A per 'edilgamal.it'"
Write-Host "3. ELIMINA i record che puntano a:"
Write-Host "   - 35.214.182.30"
Write-Host "   - 216.198.79.1"
Write-Host "4. ASSICURATI che ci sia SOLO UN record A:"
Write-Host "   Nome: edilgamal.it"
Write-Host "   Tipo: A"
Write-Host "   Valore: 76.76.19.61" -ForegroundColor Green

Write-Host "`nVERIFICA ATTUALE:" -ForegroundColor Yellow
nslookup edilgamal.it

Write-Host "`nDopo aver fatto le modifiche, rilanciare:"
Write-Host "PowerShell -ExecutionPolicy Bypass -File test-propagazione-dns.ps1" -ForegroundColor Green