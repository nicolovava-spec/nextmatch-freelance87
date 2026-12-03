# NextMatch freelance — v0.6

## Migliorie incluse
- Corretto il layout edge-to-edge Android: la WebView applica gli inset di status bar e navigation bar, evitando che orologio e batteria coprano l'intestazione.
- Mantenuto lo stesso identificativo Android e la stessa chiave localStorage `nextmatch-personal-v2` per la compatibilità con l'archivio locale precedente.
- Aggiunto registro dei pagamenti parziali per lavoro, con data, metodo e riferimento; i vecchi importi incassati vengono migrati nel registro al primo salvataggio del lavoro.
- Calcolo automatico delle ore da orario di inizio/fine, incluso il turno che supera la mezzanotte.
- Spese modificabili, collegabili a un lavoro esistente e corredate da foto ricevuta compressa.
- Possibilità di aprire la ricevuta dalla lista spese.
- Modifica di aziende e attrezzature già registrate.
- Evidenza delle scadenze di pagamento superate.
- Esportazione CSV separata di lavori e spese.
- Aggiunta al calendario Android/Google Calendar con titolo, luogo, orari e note già compilati; l’utente conferma il salvataggio nell’app calendario.
- Aggiornato il service worker per evitare di servire la cache della versione precedente.
- Aggiunta colonna Supabase `payments` con migrazione non distruttiva.

## Dati e limiti
- L'archivio locale esistente resta sullo stesso storage WebView se Android consente l'aggiornamento in-place.
- Le foto delle ricevute sono incluse nel backup JSON locale ma non vengono ancora sincronizzate su Supabase.
- Il PIN a 4 cifre e lo sblocco biometrico nativo non sono ancora inclusi; non usare questa versione come protezione di documenti sensibili.
- Questa è una build di collaudo debug, non una release firmata per Play Store.

## Prima di aggiornare
1. Aprire l'app già installata.
2. Andare in Impostazioni → Backup e ripristino → Esporta backup completo.
3. Verificare che il JSON sia stato salvato in `Download/NextMatch`.
4. Installare l'APK v0.6. Se Android segnala un conflitto di firma, non disinstallare finché il backup non è stato verificato.
5. Se è necessaria la reinstallazione, ripristinare il JSON dalle Impostazioni della nuova app.
