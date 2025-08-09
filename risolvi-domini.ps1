# SCRIPT PER RISOLVERE I PROBLEMI DEI DOMINI EDILGAMAL.IT
# Questo script aiuta a diagnosticare e risolvere i problemi di configurazione DNS

Write-Host "=== DIAGNOSI PROBLEMI DOMINI EDILGAMAL.IT ===" -ForegroundColor Yellow
Write-Host ""

# 1. Verifica DNS attuale
Write-Host "1. VERIFICA DNS ATTUALE:" -ForegroundColor Cyan
Write-Host "Controllando www.edilgamal.it..."
try {
    $dnsWww = Resolve-DnsName -Name "www.edilgamal.it" -Type A -ErrorAction SilentlyContinue
    if ($dnsWww) {
        Write-Host "   www.edilgamal.it -> $($dnsWww.IPAddress)" -ForegroundColor Green
    } else {
        Write-Host "   www.edilgamal.it -> NESSUNA RISPOSTA" -ForegroundColor Red
    }
} catch {
    Write-Host "   www.edilgamal.it -> ERRORE DNS" -ForegroundColor Red
}

Write-Host "Controllando edilgamal.it..."
try {
    $dnsMain = Resolve-DnsName -Name "edilgamal.it" -Type A -ErrorAction SilentlyContinue
    if ($dnsMain) {
        Write-Host "   edilgamal.it -> $($dnsMain.IPAddress)" -ForegroundColor Green
    } else {
        Write-Host "   edilgamal.it -> NESSUNA RISPOSTA" -ForegroundColor Red
    }
} catch {
    Write-Host "   edilgamal.it -> ERRORE DNS" -ForegroundColor Red
}

Write-Host ""

# 2. IP Vercel corretti
Write-Host "2. IP VERCEL CORRETTI:" -ForegroundColor Cyan
Write-Host "   Per record A: 76.76.19.61" -ForegroundColor White
Write-Host "   Per CNAME: cname.vercel-dns.com" -ForegroundColor White
Write-Host ""

# 3. Verifica progetti Vercel
Write-Host "3. VERIFICA PROGETTI VERCEL:" -ForegroundColor Cyan
Write-Host "Controllando progetti..."
& npx vercel projects ls 2>$null | Select-String "edil"
Write-Host ""

# 4. Verifica domini Vercel
Write-Host "4. VERIFICA DOMINI VERCEL:" -ForegroundColor Cyan
Write-Host "Domini nell'account attuale:"
& npx vercel domains ls 2>$null
Write-Host ""

# 5. Soluzioni proposte
Write-Host "5. SOLUZIONI PROPOSTE:" -ForegroundColor Yellow
Write-Host ""
Write-Host "PROBLEMA IDENTIFICATO:" -ForegroundColor Red
Write-Host "I domini sono gia' assegnati a un altro progetto/account Vercel" -ForegroundColor Red
Write-Host ""
Write-Host "SOLUZIONI:" -ForegroundColor Green
Write-Host "A) RIMUOVI DOMINI DA ALTRO PROGETTO:" -ForegroundColor Cyan
Write-Host "   1. Vai su https://vercel.com/dashboard" -ForegroundColor White
Write-Host "   2. Cerca tutti i progetti che contengono 'edilgamal'" -ForegroundColor White
Write-Host "   3. Rimuovi i domini da quei progetti" -ForegroundColor White
Write-Host "   4. Poi esegui: npx vercel domains add www.edilgamal.it" -ForegroundColor White
Write-Host "   5. Poi esegui: npx vercel domains add edilgamal.it" -ForegroundColor White
Write-Host ""
Write-Host "B) CORREGGI DNS SU SITEGROUND:" -ForegroundColor Cyan
Write-Host "   1. Vai su SiteGround DNS Manager" -ForegroundColor White
Write-Host "   2. MODIFICA il record CNAME per 'www':" -ForegroundColor White
Write-Host "      Nome: www" -ForegroundColor White
Write-Host "      Valore: cname.vercel-dns.com" -ForegroundColor White
Write-Host "   3. MODIFICA/AGGIUNGI il record A per '@':" -ForegroundColor White
Write-Host "      Nome: @ (o vuoto)" -ForegroundColor White
Write-Host "      Valore: 76.76.19.61" -ForegroundColor White
Write-Host ""
Write-Host "C) USA DOMINIO VERCEL TEMPORANEO:" -ForegroundColor Cyan
Write-Host "   Il sito e' gia' disponibile su:" -ForegroundColor White
Write-Host "   https://edil-gamal-website.vercel.app" -ForegroundColor Green
Write-Host ""

# 6. Apri dashboard Vercel
Write-Host "6. APERTURA DASHBOARD VERCEL:" -ForegroundColor Cyan
Write-Host "Aprendo dashboard Vercel per gestire i domini..."
Start-Process "https://vercel.com/dashboard"
Start-Sleep 2

# 7. Apri SiteGround
Write-Host "Aprendo SiteGround DNS Manager..."
Start-Process "https://tools.siteground.com/dns_zone_editor"
Start-Sleep 2

Write-Host ""
Write-Host "=== PROSSIMI PASSI ===" -ForegroundColor Yellow
Write-Host "1. Controlla il dashboard Vercel per progetti duplicati" -ForegroundColor White
Write-Host "2. Rimuovi domini dai progetti vecchi" -ForegroundColor White
Write-Host "3. Aggiungi domini al progetto 'edil-gamal-website'" -ForegroundColor White
Write-Host "4. Verifica che i DNS su SiteGround puntino agli IP corretti" -ForegroundColor White
Write-Host ""
Write-Host "SCRIPT COMPLETATO!" -ForegroundColor Green