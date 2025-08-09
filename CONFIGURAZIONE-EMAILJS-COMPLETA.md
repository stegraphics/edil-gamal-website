# 📧 CONFIGURAZIONE EMAILJS COMPLETA PER EDIL GAMAL

## ✅ **STATO ATTUALE:**
- ✅ Service ID configurato: `service_9dw7z9a`
- ❌ Public Key da configurare
- ❌ Template ID da configurare

## 🔧 **PASSI DA COMPLETARE:**

### 1. **OTTIENI LA PUBLIC KEY:**
1. Vai su [EmailJS Dashboard](https://dashboard.emailjs.com/)
2. Vai su **Account** → **API Keys**
3. Copia la **Public Key**
4. Sostituisci `your_public_key` nel file `.env`

### 2. **CREA UN TEMPLATE:**
1. Vai su **Email Templates**
2. Clicca **Create New Template**
3. Usa questo template:

```html
Nuovo messaggio da {{from_name}}

Email: {{from_email}}
Telefono: {{from_phone}}
Tipologia cliente: {{client_type}}

Messaggio:
{{message}}

---
Inviato dal sito www.edilgamal.it
```

4. Salva il template e copia l'**Template ID**
5. Sostituisci `your_template_id` nel file `.env`

### 3. **CONFIGURA IL SERVICE:**
Il service `service_9dw7z9a` deve essere collegato a:
- **Provider email**: Gmail, Outlook, o altro
- **Email destinazione**: `info@edilgamal.it`

### 4. **TESTA LA CONFIGURAZIONE:**
Dopo aver configurato tutto:
1. Riavvia il server di sviluppo
2. Vai su `/contacts`
3. Compila e invia il modulo
4. Controlla se ricevi l'email

## 📋 **FILE .env FINALE:**
```env
VITE_EMAILJS_PUBLIC_KEY=la_tua_public_key_qui
VITE_EMAILJS_SERVICE_ID=service_9dw7z9a
VITE_EMAILJS_TEMPLATE_ID=il_tuo_template_id_qui
```

## 🚀 **DEPLOY SU VERCEL:**
Dopo aver configurato tutto localmente:
1. Vai su Vercel Dashboard
2. Vai su **Settings** → **Environment Variables**
3. Aggiungi le 3 variabili:
   - `VITE_EMAILJS_PUBLIC_KEY`
   - `VITE_EMAILJS_SERVICE_ID`
   - `VITE_EMAILJS_TEMPLATE_ID`
4. Redeploy il progetto

## ⚠️ **IMPORTANTE:**
- Non condividere mai le chiavi API
- Il file `.env` è già nel `.gitignore`
- Le email arriveranno a `info@edilgamal.it`