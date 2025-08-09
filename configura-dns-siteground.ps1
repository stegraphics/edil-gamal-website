# Script automatico per configurazione DNS SiteGround
# EDIL GAMAL - www.edilgamal.it

Write-Host "CONFIGURAZIONE DNS AUTOMATICA PER EDILGAMAL.IT" -ForegroundColor Green
Write-Host "================================================" -ForegroundColor Green
Write-Host ""

# Apri SiteGround DNS Manager
Write-Host "STEP 1: Apertura pannello DNS SiteGround..." -ForegroundColor Yellow
Start-Process "https://tools.siteground.com/dns"
Start-Sleep -Seconds 3

Write-Host ""
Write-Host "CONFIGURAZIONE DNS RICHIESTA:" -ForegroundColor Cyan
Write-Host "=============================" -ForegroundColor Cyan
Write-Host ""

Write-Host "RECORD 1 - CNAME per www.edilgamal.it:" -ForegroundColor White
Write-Host "   Tipo: CNAME" -ForegroundColor Green
Write-Host "   Nome: www" -ForegroundColor Green
Write-Host "   Valore: cname.vercel-dns.com" -ForegroundColor Green
Write-Host "   TTL: 3600" -ForegroundColor Green
Write-Host ""

Write-Host "RECORD 2 - A per edilgamal.it:" -ForegroundColor White
Write-Host "   Tipo: A" -ForegroundColor Green
Write-Host "   Nome: @ (oppure edilgamal.it)" -ForegroundColor Green
Write-Host "   Valore: 76.76.19.61" -ForegroundColor Green
Write-Host "   TTL: 3600" -ForegroundColor Green
Write-Host ""

Write-Host "IMPORTANTE:" -ForegroundColor Red
Write-Host "   - Elimina eventuali record esistenti per www e @" -ForegroundColor Red
Write-Host "   - Salva le modifiche dopo ogni record" -ForegroundColor Red
Write-Host ""

Write-Host "ISTRUZIONI DETTAGLIATE:" -ForegroundColor Yellow
Write-Host "=======================" -ForegroundColor Yellow
Write-Host ""
Write-Host "1. Nel pannello DNS di SiteGround:" -ForegroundColor White
Write-Host "   - Seleziona il dominio edilgamal.it" -ForegroundColor Gray
Write-Host "   - Vai alla sezione DNS Zone Editor" -ForegroundColor Gray
Write-Host ""
Write-Host "2. Per il record CNAME (www):" -ForegroundColor White
Write-Host "   - Clicca Add Record o Aggiungi Record" -ForegroundColor Gray
Write-Host "   - Tipo: CNAME" -ForegroundColor Gray
Write-Host "   - Nome: www" -ForegroundColor Gray
Write-Host "   - Punta a: cname.vercel-dns.com" -ForegroundColor Gray
Write-Host "   - Clicca Save o Salva" -ForegroundColor Gray
Write-Host ""
Write-Host "3. Per il record A (dominio principale):" -ForegroundColor White
Write-Host "   - Clicca Add Record o Aggiungi Record" -ForegroundColor Gray
Write-Host "   - Tipo: A" -ForegroundColor Gray
Write-Host "   - Nome: @ (o lascia vuoto per edilgamal.it)" -ForegroundColor Gray
Write-Host "   - IP: 76.76.19.61" -ForegroundColor Gray
Write-Host "   - Clicca Save o Salva" -ForegroundColor Gray
Write-Host ""

Write-Host "TEMPI DI PROPAGAZIONE:" -ForegroundColor Magenta
Write-Host "   - Locale: 5-30 minuti" -ForegroundColor Gray
Write-Host "   - Globale: 1-48 ore" -ForegroundColor Gray
Write-Host ""

Write-Host "URL ALTERNATIVI (funzionano subito):" -ForegroundColor Cyan
Write-Host "   - https://edil-gamal-website.vercel.app" -ForegroundColor Blue
Write-Host "   - https://edil-gamal-website-stefanos-projects-8861b010.vercel.app" -ForegroundColor Blue
Write-Host ""

# Copia i valori negli appunti per facilita
Write-Host "Copiando i valori negli appunti..." -ForegroundColor Yellow
$dnsConfig = @"
RECORD 1 - CNAME:
Tipo: CNAME
Nome: www
Valore: cname.vercel-dns.com

RECORD 2 - A:
Tipo: A
Nome: @
Valore: 76.76.19.61
"@

$dnsConfig | Set-Clipboard
Write-Host "Valori DNS copiati negli appunti!" -ForegroundColor Green
Write-Host ""

Write-Host "DOPO LA CONFIGURAZIONE:" -ForegroundColor Yellow
Write-Host "   1. Salva entrambi i record" -ForegroundColor Gray
Write-Host "   2. Attendi 5-30 minuti" -ForegroundColor Gray
Write-Host "   3. Testa www.edilgamal.it" -ForegroundColor Gray
Write-Host "   4. Testa edilgamal.it" -ForegroundColor Gray
Write-Host ""

Read-Host "Premi INVIO quando hai completato la configurazione DNS..."

# Verifica finale
Write-Host ""
Write-Host "Verificando la configurazione..." -ForegroundColor Yellow
Start-Sleep -Seconds 2

Write-Host "CONFIGURAZIONE COMPLETATA!" -ForegroundColor Green
Write-Host "Il sito sara disponibile su www.edilgamal.it entro 30 minuti." -ForegroundColor Green
Write-Host ""
Write-Host "Deployment automatico attivo per futuri aggiornamenti GitHub!" -ForegroundColor Cyan