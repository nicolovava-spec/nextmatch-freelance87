# NextMatch Personal Freelance v0.6 — collegamento cloud

## Cosa contiene questa versione
- App PWA locale esistente, con backup JSON.
- Schermata per configurare Supabase Project URL e Publishable key.
- Accesso email/password Supabase.
- Primo trasferimento guidato: upload locale oppure download cloud.
- Dopo il primo trasferimento scelto, i salvataggi dell'app vengono sincronizzati automaticamente con le tabelle `profiles`, `work_entries`, `expenses`, `companies` ed `equipment`.
- Le policy RLS isolano i record in base all'utente autenticato.

## Prima di usarla
1. Nel progetto Supabase, verifica che la migrazione `supabase/migrations/001_private_owner_schema.sql` sia stata eseguita senza errori. Se le tabelle sono già presenti, non eseguire modifiche manuali a caso.
2. In Authentication → Users verifica che il tuo utente esista e abbia confermato l'email. La registrazione pubblica può restare disabilitata.
3. In Project Settings / API (o Integrations → Data API) copia il **Project URL**.
4. In API Keys copia la **Publishable key** (`sb_publishable_...`). Non usare né condividere `Secret key` / `service_role`.
5. Pubblica questa cartella su un hosting HTTPS statico (per esempio un hosting statico che supporti file HTML, JS, CSS e manifest). Non aprire `index.html` come `file://`: login e PWA richiedono un'origine web.
6. Apri il sito HTTPS → Impostazioni → Cloud privato. Incolla URL e Publishable key, salva, poi accedi con email e password.
7. Al primo accesso scegli una sola operazione:
   - **Carica dati locali sul cloud**: i dati sul dispositivo diventano la copia iniziale; eventuali record cloud dello stesso utente non presenti localmente vengono eliminati.
   - **Scarica dati dal cloud**: sostituisce i dati locali con quelli presenti su Supabase.
8. Da quel momento, le modifiche salvate nell'app vengono inviate automaticamente al cloud.

## Importante
- Fai un backup JSON prima del primo trasferimento.
- Il primo upload/download è distruttivo per la destinazione che viene sostituita: leggi bene la conferma.
- Usa lo stesso account Supabase su tutti i dispositivi.
- La chiave Publishable è destinata al client; la sicurezza dei dati dipende dalle policy RLS. Non inserire mai la Secret key nel browser.
- La sincronizzazione automatica è una sincronizzazione di snapshot per le cinque tabelle sopra: evita di modificare gli stessi dati contemporaneamente da due dispositivi. Non è ancora un motore di sincronizzazione conflitti/offline avanzato.
- Documenti/allegati, tabelle `invoices`, `payments` e `documents` e notifiche non sono ancora collegati alla sincronizzazione in questa versione.
- La PWA deve essere servita da HTTPS e testata sul tuo hosting prima di inserire dati reali. Conserva backup periodici.


## Nota sincronizzazione v0.6
Gli aggiornamenti ordinari non effettuano più la cancellazione completa dei record cloud assenti dal dispositivo. Le eliminazioni fatte nell'app vengono registrate e sincronizzate come eliminazioni puntuali. Evita comunque modifiche simultanee alla stessa scheda da dispositivi diversi: la risoluzione automatica dei conflitti non è ancora implementata.


## Aggiornamento schema v0.6

Se il database Supabase era già stato configurato con la versione precedente, riesegui `001_private_owner_schema.sql` nel SQL Editor: aggiunge `payments` a `work_entries` senza eliminare i record esistenti. Il registro pagamenti viene così sincronizzato insieme al totale incassato. Le immagini delle ricevute restano nel backup locale in questa release.


## Collegamento progetto NextMatch (versione 1.0.9)

Il Project URL del progetto configurato è precompilato nella schermata Cloud privato. Devi ancora incollare nell’app la Publishable key `sb_publishable_...` copiata da Project Settings → API Keys. Non inserire mai `sb_secret_...` o la chiave OpenAI nell’app.

## Attivare l'assistente AI GUIDE (versione 1.0.9)

L'assistente AI usa una Supabase Edge Function. La chiave OpenAI non va mai inserita nell'app, nel file JavaScript o nella configurazione Android.

1. Crea una API key su OpenAI Platform (la fatturazione API è separata dall'abbonamento ChatGPT).
2. Dalla cartella `NextMatchAndroid` installa/usa Supabase CLI e collega il progetto: `supabase login` e `supabase link --project-ref IL_TUO_PROJECT_REF`.
3. Imposta il segreto: `supabase secrets set OPENAI_API_KEY=LA_TUA_CHIAVE`. Non inserirlo in file committati o screenshot.
4. Pubblica la funzione: `supabase functions deploy broadcast-guide-ai` (non usare `--no-verify-jwt`; la verifica JWT deve restare attiva).
5. Nell'app configura Supabase URL e Publishable key, quindi accedi con il tuo account. Apri GUIDE e prova una domanda.

La funzione invia al modello soltanto la domanda tecnica e l'indice delle guide (titoli, procedure e riferimenti pubblici). Non invia i dati personali o amministrativi dell'app. Il modello è istruito a non inventare comandi o procedure e a dichiarare quando la libreria non contiene informazioni sufficienti. La funzione non è stata pubblicata sul tuo progetto e richiede una chiave API OpenAI valida; finché non viene configurata, resta disponibile la ricerca locale. Le chiamate API OpenAI possono generare costi secondo il listino del tuo account Platform.

## Aggiornamento 1.1.0 — analisi GUIDE con foto
Dopo aver aggiornato il repository, pubblicare la funzione aggiornata:

```bash
supabase functions deploy broadcast-guide-ai
```

La funzione usa `OPENAI_API_KEY` già salvata nei Secrets Supabase. Non inserire mai la Secret key Supabase nell'app Android. La richiesta fotografica richiede login utente e accetta immagini JPG/PNG/WebP compresse.

## Aggiornamento NextMatch 1.2.0 — Assistente Guide con foto
Dopo aver aggiornato il progetto Android, pubblica la funzione aggiornata dal repository:

```bash
supabase functions deploy broadcast-guide-ai
```

Verifica che il secret `OPENAI_API_KEY` sia configurato nel progetto Supabase e che il modello indicato nella funzione sia disponibile per il tuo account API. Non inserire mai la secret key Supabase nell'app Android.
