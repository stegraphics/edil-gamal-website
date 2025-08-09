# CORREZIONE URGENTE DNS EDILGAMAL.IT
# Il dominio punta ancora al vecchio WordPress invece che a Vercel

Write-Host "=== CORREZIONE DNS EDILGAMAL.IT ===" -ForegroundColor Red
Write-Host ""

# Verifica situazione attuale
Write-Host "SITUAZIONE ATTUALE:" -ForegroundColor Yellow
Write-Host "www.edilgamal.it punta a: 35.214.182.30 (VECCHIO WORDPRESS)" -ForegroundColor Red
Write-Host "DEVE puntare a: cname.vercel-dns.com (VERCEL)" -ForegroundColor Green
Write-Host ""

# IP Vercel corretti
Write-Host "VALORI CORRETTI PER VERCEL:" -ForegroundColor Cyan
Write-Host "Record CNAME per 'www':" -ForegroundColor White
Write-Host "  Nome: www" -ForegroundColor Yellow
Write-Host "  Valore: cname.vercel-dns.com" -ForegroundColor Green
Write-Host ""
Write-Host "Record A per dominio principale:" -ForegroundColor White
Write-Host "  Nome: @ (o vuoto o edilgamal.it)" -ForegroundColor Yellow
Write-Host "  Valore: 76.76.19.61" -ForegroundColor Green
Write-Host ""

# Istruzioni dettagliate
Write-Host "ISTRUZIONI PASSO-PASSO:" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. APRI SITEGROUND DNS MANAGER" -ForegroundColor Yellow
Write-Host "   - Vai su: https://tools.siteground.com/dns_zone_editor" -ForegroundColor White
Write-Host "   - Seleziona il dominio: edilgamal.it" -ForegroundColor White
Write-Host ""
Write-Host "2. MODIFICA IL RECORD CNAME PER 'www'" -ForegroundColor Yellow
Write-Host "   - Trova il record CNAME con nome 'www'" -ForegroundColor White
Write-Host "   - Clicca sull'icona di modifica (matita)" -ForegroundColor White
Write-Host "   - Cambia il valore da quello attuale a:" -ForegroundColor White
Write-Host "     cname.vercel-dns.com" -ForegroundColor Green
Write-Host "   - Salva le modifiche" -ForegroundColor White
Write-Host ""
Write-Host "3. VERIFICA/AGGIUNGI RECORD A PER DOMINIO PRINCIPALE" -ForegroundColor Yellow
Write-Host "   - Cerca un record A con nome '@' o vuoto" -ForegroundColor White
Write-Host "   - Se esiste, modificalo con valore: 76.76.19.61" -ForegroundColor Green
Write-Host "   - Se non esiste, creane uno nuovo:" -ForegroundColor White
Write-Host "     Tipo: A" -ForegroundColor White
Write-Host "     Nome: @ (o lascia vuoto)" -ForegroundColor White
Write-Host "     Valore: 76.76.19.61" -ForegroundColor Green
Write-Host ""
Write-Host "4. ELIMINA RECORD VECCHI (SE PRESENTI)" -ForegroundColor Yellow
Write-Host "   - Elimina eventuali record A per 'www' che puntano a 35.214.182.30" -ForegroundColor White
Write-Host "   - Mantieni solo il CNAME per 'www'" -ForegroundColor White
Write-Host ""

# Copia valori negli appunti
Write-Host "COPIANDO VALORI NEGLI APPUNTI..." -ForegroundColor Cyan
$valori = @"
RECORD CNAME per www:
Nome: www
Valore: cname.vercel-dns.com

RECORD A per dominio principale:
Nome: @
Valore: 76.76.19.61
"@

$valori | Set-Clipboard
Write-Host "Valori copiati negli appunti!" -ForegroundColor Green
Write-Host ""

# Apri SiteGround
Write-Host "APRENDO SITEGROUND DNS MANAGER..." -ForegroundColor Cyan
Start-Process "https://tools.siteground.com/dns_zone_editor"
Start-Sleep 3

Write-Host ""
Write-Host "=== DOPO LE MODIFICHE ===" -ForegroundColor Yellow
Write-Host "1. Aspetta 5-30 minuti per la propagazione DNS" -ForegroundColor White
Write-Host "2. Testa di nuovo: https://www.edilgamal.it" -ForegroundColor White
Write-Host "3. Dovrebbe mostrare il sito EDIL GAMAL invece di WordPress" -ForegroundColor White
Write-Host ""
Write-Host "IMPORTANTE: Il problema e' che i DNS puntano ancora al vecchio hosting!" -ForegroundColor Red
Write-Host "Una volta corretti, il sito funzionera' perfettamente." -ForegroundColor Green