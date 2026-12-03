# NextMatch freelance — Android

Progetto Android nativo (contenitore Android con WebView locale) per installare NextMatch come app sul telefono. L'interfaccia e la logica sono incluse negli asset dell'app: non serve un hosting web per aprire la parte personale.

## Cosa è pronto in questo pacchetto · v1.0.5

- Progetto Android Studio con identificativo `com.nextmatch.freelance`.
- Schermata app a tutto schermo, icona NextMatch e barra di sistema coordinata.
- File HTML/CSS/JavaScript inclusi nell'APK: la parte personale si apre anche senza connessione.
- Dati salvati nel profilo locale della WebView sul telefono, mantenendo la compatibilità con l’archivio v0.5.
- Esportazione backup JSON e CSV nella cartella `Download/NextMatch` tramite Android.
- Ripristino backup JSON dal selettore file Android.
- Registro di più incassi per singolo lavoro, con metodo, data e riferimento.
- Calcolo automatico delle ore tra inizio e fine, anche oltre la mezzanotte.
- Spese modificabili e collegate a un lavoro esistente.
- Foto ricevute compresse e incluse nel backup locale.
- Esportazione separata CSV di lavori e spese.
- Invio di un lavoro al calendario Android/Google Calendar, con titolo, luogo, orari e note precompilati.
- Correzione delle aree sicure Android: barra di stato e batteria non coprono più l’intestazione.
- Accesso alla rete per il collegamento Supabase, quando viene configurato.
- Workflow GitHub Actions incluso per generare automaticamente l'APK debug.
- Navigazione Android con tasto Indietro: chiusura finestre, ritorno alla Home e conferma prima di uscire.
- Collegamento Diretta.it nelle schede delle partite, con ricerca mirata quando non è disponibile un URL ufficiale verificato.
- PIN locale di 4 cifre con hash PBKDF2 e salt casuale, limitazione tentativi e possibilità di usare anche l’impronta Android.
- Blocco dell’app al ritorno in primo piano quando è attiva una protezione PIN o biometrica.
- Promemoria locali dei lavori futuri, ripristinati anche dopo il riavvio del telefono.

## Generare l'APK con Android Studio

1. Aprire Android Studio e scegliere **Open**.
2. Selezionare la cartella `NextMatchAndroid` (quella che contiene `settings.gradle.kts`).
3. Attendere la sincronizzazione Gradle e installare Android SDK Platform 35 se richiesto.
4. Selezionare **Build → Build Bundle(s) / APK(s) → Build APK(s)**.
5. L'APK debug sarà in `app/build/outputs/apk/debug/app-debug.apk`.
6. Copiare l'APK sul Pixel, aprirlo e autorizzare l'installazione da quella sorgente se Android lo richiede.

## Generare l'APK con GitHub Actions

Caricare il contenuto di questa cartella in un repository GitHub, poi aprire **Actions → Build NextMatch Android APK → Run workflow**. Al termine, scaricare l'artifact `NextMatch-freelance-debug-apk`.

## Dati e cloud

- I dati personali della versione attuale sono salvati localmente nella WebView del dispositivo.
- Il backup manuale è disponibile nelle Impostazioni dell'app; conserva una copia periodica.
- Il cloud Supabase richiede il Project URL, la Publishable key e un account già configurato. Non inserire mai una Secret/service_role key nell'app.
- La migrazione SQL è inclusa come `001_private_owner_schema.sql`; eseguirla solo se non è già stata applicata al progetto.
- La sincronizzazione attuale copre profilo, lavori (incluso il registro incassi e i metadati delle partite sportive), spese, aziende e attrezzatura. Per aggiornare un database Supabase già esistente, rieseguire lo script SQL aggiornato: aggiunge le colonne pagamenti e sports_data senza cancellare i dati. Le foto delle ricevute restano nel backup locale e non vengono caricate sul cloud in questa versione. Non è ancora una sincronizzazione multi-dispositivo con risoluzione dei conflitti.

## Funzioni ancora da completare prima della pubblicazione Play Store

- Archivio e caricamento di fatture/ricevute su storage cloud privato.
- Promemoria locali per le scadenze di pagamento delle fatture (i promemoria dei lavori sono già disponibili).
- Test end-to-end su dispositivo reale e configurazione cloud reale.
- Firma release (keystore) e scheda Play Store.

Questa cartella produce un APK debug per test. Non è ancora un APK release firmato per la pubblicazione sul Play Store.

## Prima di installare un aggiornamento

Dalla versione già installata, apri **Impostazioni → Backup e ripristino → Esporta backup completo** e conserva il JSON in Download/NextMatch. Se Android segnala un conflitto di firma durante l'aggiornamento, non disinstallare prima di avere verificato il backup: la disinstallazione elimina i dati locali dell'app. In caso di reinstallazione, ripristina il JSON dalla stessa sezione.

## Verifiche ancora necessarie prima della release definitiva

- Test su dispositivo reale: configurazione PIN, tentativi errati, sblocco con impronta, ritorno dall'app in background e notifiche su Android 13+.
- Test delle notifiche dopo riavvio del dispositivo e modifica/eliminazione di un lavoro.
- Caricamento delle ricevute nello Storage privato Supabase (le immagini restano nel backup locale e non sono sincronizzate nel cloud).
- Test end-to-end su Pixel e configurazione cloud reale prima di distribuire l'aggiornamento.


## Aggiornamento grafico v0.7
- Nuova identità visiva scura con accenti verde acqua e blu.
- Dashboard, statistiche, schede, moduli e navigazione ridisegnati.
- Migliorata la leggibilità e la disposizione su smartphone, mantenendo gli ID HTML e i flussi JavaScript esistenti.
- Versione Android aggiornata a 0.7.0 (versionCode 7).


## v0.8.0 — Redesign mobile
- Dashboard e navigazione riprogettate per smartphone.
- Grafico mensile entrate/spese.
- Correzione insets Android per status bar e navigation bar.
- Schema dati e identificativi dei moduli mantenuti per compatibilità.


## Release 0.9.0 — funzioni richieste
- Accesso biometrico Android tramite `BiometricPrompt` (attivabile dalle Impostazioni; richiede impronta già registrata sul dispositivo).
- Collegamento degli impegni al calendario Android tramite Intent `ACTION_INSERT`; l'utente può scegliere Google Calendar e confermare il salvataggio.
- Assistente contestuale locale: risponde a domande sulle funzioni dell'app e riepiloga i dati salvati sul dispositivo.
- Grafico mensile incassi/residui nella sezione Economia.
- Grafico delle spese per categoria nella sezione Spese.
- Identità visiva distinta per le sezioni.
- Versione Android 0.9.0, versionCode 9.

**Limite dell'assistente:** questa versione non chiama un modello AI generativo remoto. Per conversazioni generative libere servirà configurare un provider AI e un backend sicuro; non inserire API key segrete nell'app.


## Firma debug stabile
Il progetto include `app/nextmatch-debug.keystore` per mantenere la stessa firma tra le build debug future. Il repository che contiene questo keystore deve rimanere privato. Questa chiave è esclusivamente per test/debug e non è una chiave di pubblicazione Play Store.


## Release 0.9.1
Calendario mensile con eventi per giorno; ricerca web di service/aziende e partite per data tramite Google Search; Home e statistiche mostrate solo nella schermata Home; autenticazione biometrica richiesta all'avvio e al rientro in app per nuove installazioni.
Le ricerche web aprono risultati nel browser: non importano automaticamente aziende o partite. La verifica e la registrazione in NextMatch restano manuali.


## Release 0.9.2 hotfix
Corretto l'ordine di inizializzazione JavaScript di `selectedCalendarDay`: in 0.9.1 `today()` veniva invocata prima della sua dichiarazione `const`, causando un errore all'avvio che interrompeva tutto lo script e quindi la navigazione delle schede.


## Release 0.9.3
Correzione responsive della scheda Economia: riepiloghi, pulsante CSV, grafico, legenda, mesi e righe dei compensi non devono più allargare la pagina sui telefoni.


## Release 0.9.4
Nuovo inserimento eventi sportivi: sport, competizione/campionato, città e impianto suggerito da archivio locale per le principali città italiane. Ricerca Google dell'impianto per località non presenti. Pulsante per salvare il lavoro e aprire direttamente l'inserimento in Google Calendar.


## Release 0.9.5
La sezione Agenda include ricerca strutturata di eventi sportivi per data, sport, competizione e città. Ricerca Italia tramite SportsEvents24 per calcio, basket, pallavolo e rugby. È possibile importare una partita in un nuovo lavoro NextMatch; sede e orario vanno verificati e completati prima del salvataggio.


## Release 0.9.6
Le partite trovate nell'Agenda vengono mostrate in card con stemmi delle squadre quando disponibili, risultato/orario e competizione. È disponibile una scheda dettaglio partita con importazione diretta del service. Gli stemmi vengono cercati separatamente su TheSportsDB e memorizzati in cache; in assenza di un badge viene mostrato il monogramma della squadra.


## Release 0.9.7
In Agenda è disponibile l'Archivio partite persistente: le partite importate vengono salvate con ID evento, squadre, data, competizione e impianto. I risultati recenti vengono verificati su SportsEvents24; per il calcio TheSportsDB può aggiungere il risultato e la timeline dei marcatori. Il controllo automatico avviene all'apertura e al ritorno in primo piano, oltre al pulsante di aggiornamento manuale. La disponibilità dipende dalla copertura delle fonti.


## Release 1.0.4

Migliorata la navigazione con il tasto Indietro Android, il ripristino robusto dei backup e la validazione dei collegamenti diretti Diretta.it. Aggiornato il workflow GitHub Actions per compilare direttamente il progetto 1.0.4. Versione 1.0.4, versionCode 23. Vedi `RELEASE_NOTES_v1.0.4.md`.


## Release 1.0.5

Aggiunto PIN locale di 4 cifre con derivazione PBKDF2-HMAC-SHA256 e salt casuale, verifica con limitazione dei tentativi, sblocco biometrico mantenuto come alternativa e blocco al ritorno in app. Aggiunti promemoria locali per i lavori futuri, con notifica 24 ore prima (oppure 2 ore prima se il preavviso di un giorno è già passato), autorizzazione notifiche Android e ripristino degli allarmi dopo il riavvio del dispositivo. Versione 1.0.5, versionCode 24.


## Versione 1.0.6
Nuova libreria GUIDE broadcast e aggiornamento grafico. La ricerca assistita è locale/offline e non invia le domande a un modello AI esterno.


## Versione 1.0.7 — Assistente AI GUIDE
L'assistente AI viene eseguito tramite la Edge Function Supabase `broadcast-guide-ai`. La chiave OpenAI deve essere configurata esclusivamente nei Supabase Secrets (`OPENAI_API_KEY`); non inserirla nel codice client. Per pubblicare la funzione e attivare l'assistente, seguire `SUPABASE_SETUP.md`. Senza deploy e chiave API l'app continua a usare la ricerca locale delle guide. La funzione richiede un utente autenticato Supabase e verifica JWT attiva.

## Release 1.0.9 — Navigazione e archivio risultati
Su smartphone la barra principale mantiene sempre visibili GUIDE e le quattro sezioni operative principali; le altre sezioni sono raccolte in Altro. Le voci Spese e Attrezzatura aprono i rispettivi pannelli. Nell'Archivio partite il pulsante Aggiorna risultati esegue il controllo delle fonti integrate; è disponibile anche il controllo per singolo evento. Il controllo automatico parte all'avvio, all'apertura dell'archivio e al ritorno in primo piano, con intervallo di sei ore mentre l'app rimane aperta. Non è un servizio in background quando l'app è chiusa. I dati dei lavori e dei pagamenti vengono mantenuti; i risultati vengono modificati solo quando una fonte restituisce un abbinamento disponibile. La copertura non è garantita per ogni competizione e sport.
