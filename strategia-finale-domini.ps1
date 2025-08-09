# STRATEGIA FINALE PER DOMINI EDILGAMAL
Write-Host "STRATEGIA FINALE PER DOMINI EDILGAMAL" -ForegroundColor Cyan
Write-Host "=" * 50

Write-Host "`nSITUAZIONE ATTUALE:" -ForegroundColor Yellow
Write-Host "- I domini www.edilgamal.it e edilgamal.it sono gia' assegnati ad un altro progetto"
Write-Host "- Il sito funziona perfettamente su: https://edil-gamal-website.vercel.app"
Write-Host "- I DNS su SiteGround puntano ancora al vecchio hosting WordPress"

Write-Host "`nSOLUZIONI DISPONIBILI:" -ForegroundColor Green

Write-Host "`n1. DASHBOARD VERCEL (CONSIGLIATA):"
Write-Host "   - Vai su https://vercel.com/dashboard"
Write-Host "   - Cerca progetti con 'edilgamal'"
Write-Host "   - Trova dove sono i domini"
Write-Host "   - Rimuovili e aggiungili a edil-gamal-website"

Write-Host "`n2. USA DOMINIO VERCEL:"
Write-Host "   - Il sito e' gia' live su: https://edil-gamal-website.vercel.app"
Write-Host "   - Funziona perfettamente"
Write-Host "   - Nessuna configurazione aggiuntiva necessaria"

Write-Host "`n3. CONFIGURA DNS DIRETTAMENTE:"
Write-Host "   - Su SiteGround, configura:"
Write-Host "     * www: A record -> 76.76.19.61"
Write-Host "     * @: A record -> 76.76.19.61"
Write-Host "   - Poi forza l'aggiunta dei domini"

Write-Host "`nTEST ATTUALE:" -ForegroundColor Cyan
Write-Host "Testando connettivita' sito Vercel..."
try {
    $response = Invoke-WebRequest -Uri "https://edil-gamal-website.vercel.app" -Method Head -TimeoutSec 10
    Write-Host "✅ SITO VERCEL FUNZIONA: Status $($response.StatusCode)" -ForegroundColor Green
} catch {
    Write-Host "❌ PROBLEMA SITO VERCEL: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host "`nRACCOMANDAZIONE:" -ForegroundColor Yellow
Write-Host "Usa il dashboard Vercel per trovare e spostare i domini, oppure"
Write-Host "usa il dominio Vercel che gia' funziona perfettamente!"

Write-Host "`nURL FUNZIONANTE:" -ForegroundColor Green
Write-Host "https://edil-gamal-website.vercel.app"