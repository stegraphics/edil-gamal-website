# VERIFICA E CORREZIONE DOMINI VERCEL
Write-Host "🔍 VERIFICA DOMINI VERCEL PER EDIL GAMAL" -ForegroundColor Cyan
Write-Host "=" * 50

# 1. Verifica progetti Vercel
Write-Host "`n📋 PROGETTI VERCEL:" -ForegroundColor Yellow
npx vercel projects ls

# 2. Verifica domini attuali
Write-Host "`n🌐 DOMINI ATTUALI:" -ForegroundColor Yellow
npx vercel domains ls

# 3. Verifica DNS attuali
Write-Host "`n🔍 VERIFICA DNS ATTUALI:" -ForegroundColor Yellow
Write-Host "DNS per www.edilgamal.it:"
nslookup www.edilgamal.it
Write-Host "`nDNS per edilgamal.it:"
nslookup edilgamal.it

# 4. Rimuovi domini problematici
Write-Host "`n🗑️ RIMOZIONE DOMINI PROBLEMATICI:" -ForegroundColor Red
Write-Host "Rimuovo www.edilgamal.it..."
npx vercel domains rm www.edilgamal.it --yes
Write-Host "Rimuovo edilgamal.it..."
npx vercel domains rm edilgamal.it --yes

# 5. Aggiungi domini al progetto corretto
Write-Host "`n➕ AGGIUNTA DOMINI AL PROGETTO:" -ForegroundColor Green
Write-Host "Aggiungo www.edilgamal.it..."
npx vercel domains add www.edilgamal.it --yes
Write-Host "Aggiungo edilgamal.it..."
npx vercel domains add edilgamal.it --yes

# 6. Verifica finale
Write-Host "`n✅ VERIFICA FINALE:" -ForegroundColor Green
npx vercel domains ls

Write-Host "`n🎯 PROSSIMI PASSI:" -ForegroundColor Cyan
Write-Host "1. Verifica che i domini siano ora collegati correttamente"
Write-Host "2. Controlla che i DNS su SiteGround puntino a:"
Write-Host "   - www: A record -> 76.76.19.61"
Write-Host "   - @: A record -> 76.76.19.61"
Write-Host "3. Aspetta 5-30 minuti per la propagazione DNS"
Write-Host "4. Testa https://www.edilgamal.it e https://edilgamal.it"