# NextMatch freelance 0.9.0

## Novità
- Sblocco con impronta tramite AndroidX BiometricPrompt. Attivazione facoltativa da Impostazioni.
- Pulsante assistente nel titolo e finestra chat contestuale. L'assistente fornisce istruzioni d'uso e riepiloghi dai dati locali. Non è un LLM generativo cloud.
- Azione per aggiungere ogni lavoro al calendario Android. Dal selettore l'utente può scegliere Google Calendar e confermare l'evento.
- Grafico incassi e residui mensili nella sezione Economia.
- Grafico spese per categoria nella sezione Spese.
- Identità visuale delle sezioni più distinta.
- Mantenuto lo schema dati locale `nextmatch-personal-v2` e i flussi di backup/cloud.

## Sicurezza e limiti
- L'impronta usa l'autenticazione biometrica forte del sistema Android. Il dispositivo deve avere impronta configurata e blocco schermo.
- Il calendario si apre tramite intent Android: l'app non scrive direttamente nel calendario senza conferma dell'utente.
- L'assistente contestuale lavora in locale e non invia i dati a servizi AI esterni. Per un vero modello generativo serve un backend/API configurato separatamente.

## Versione
- versionCode 9
- versionName 0.9.0

## Build debug
- Incluso keystore debug stabile per consentire aggiornamenti APK successivi senza cambiare firma. Mantenere privato il repository; non usare questa chiave per la pubblicazione Play Store.
