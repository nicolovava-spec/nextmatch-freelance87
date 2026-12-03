# NextMatch freelance 1.0.5

## Sicurezza
- Aggiunta configurazione e disattivazione del PIN personale di 4 cifre.
- Il PIN non viene salvato in chiaro: viene conservato un hash PBKDF2-HMAC-SHA256 con salt casuale.
- Dopo cinque tentativi errati viene applicato un blocco temporaneo di 30 secondi.
- Il PIN può essere usato da solo o insieme all'impronta Android.
- Rimosso lo sblocco temporaneo che consentiva di saltare la protezione; l'app si riblocca al ritorno in primo piano.

## Promemoria
- I lavori futuri salvati generano un promemoria locale 24 ore prima dell'orario previsto.
- Se il preavviso di 24 ore è già passato, il promemoria viene impostato 2 ore prima, se ancora possibile.
- Per lavori senza orario viene usato come riferimento le 09:00.
- Gli allarmi vengono ripristinati dopo il riavvio del dispositivo e cancellati quando si elimina il lavoro.
- Aggiunta la richiesta del permesso notifiche Android 13+.

## Versione
- versionCode 24
- versionName 1.0.5
