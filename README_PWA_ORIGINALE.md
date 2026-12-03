# NextMatch Personal Freelance v0.2

App web progressiva, ottimizzata per Android e installabile come PWA.

## Funzioni presenti
- Dashboard economica e riepilogo annuale.
- Archivio lavori: evento, data, azienda, ruolo, luogo, tipo, orari, ore, compenso, fattura, scadenza, incassi e note.
- Agenda mensile e prossimi impegni.
- Situazione economica: da fatturare, fatturato da incassare, incassato e residui.
- Registro spese con categorie, chilometri e collegamento al lavoro.
- Rubrica aziende e referenti con tariffa abituale.
- Inventario attrezzatura con seriale, valore e garanzia.
- Ricerca e filtri, export CSV, backup JSON e ripristino.
- Funzionamento offline dopo il primo caricamento.

## Installazione sul Pixel
1. Caricare la cartella su un hosting HTTPS privato.
2. Aprire l'URL con Chrome su Android.
3. Menu Chrome → Installa app / Aggiungi a schermata Home.

## Stato cloud e sicurezza
Questa versione salva i dati in locale nel browser del dispositivo e permette backup manuali. Non è ancora collegata a un database cloud, quindi non sincronizza automaticamente tra telefono e altri dispositivi. Per attivare il modello “both” occorrono credenziali di un progetto Supabase/Firebase, autenticazione privata, policy di accesso, database e storage protetto. Non inserire documenti fiscali o dati sensibili su un hosting pubblico prima di configurare autenticazione e protezioni.

## Note
- I campi fiscali sono volutamente descrittivi: lordo/netto, IVA, ritenute e contributi dipendono dal tuo regime e vanno configurati con il commercialista.
- La funzione di backup è manuale: conserva più copie in luoghi sicuri.
- La versione non genera ancora APK nativo e non integra notifiche push Android.


## Preparazione cloud v0.3
Vedi `SUPABASE_SETUP.md` e `supabase/migrations/001_private_owner_schema.sql` per creare il database privato con Row Level Security. Le credenziali progetto sono necessarie per completare il collegamento reale. Il client di esempio è in `supabase/client.example.js`.


## v0.4 cloud
Questa versione include interfaccia Supabase, accesso email/password e trasferimento/sincronizzazione dei dati delle cinque tabelle gestite. Vedi `SUPABASE_SETUP.md` per la pubblicazione HTTPS e il primo trasferimento.


## v0.5 — stabilizzazione cloud
- Sincronizzazione automatica non distruttiva: gli upload ordinari non cancellano record cloud solo perché assenti dal dispositivo.
- Eliminazioni esplicite tracciate e inviate al cloud al successivo sync.
- Conferma di sostituzione mantenuta solo per il caricamento iniziale/manuale completo.
- Data locale corretta per evitare slittamenti UTC in Italia.
- Filtri anno mantenuti durante gli aggiornamenti dell'interfaccia.
- Nome profilo mostrato nella schermata iniziale.

La sincronizzazione non risolve ancora le modifiche simultanee dello stesso record da più dispositivi: usare un dispositivo alla volta per modificare la stessa scheda.
