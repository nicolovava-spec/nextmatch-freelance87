# NextMatch freelance 1.1.0

## Ripristino dati sicuro
- Il ripristino JSON ora esegue un'unione per ID invece di sostituire i dati locali.
- I record esistenti non vengono cancellati; i nuovi record vengono aggiunti.
- I dati del backup aggiornano il cloud tramite upsert senza cancellare righe cloud non incluse nel backup.
- Messaggio finale con conteggi prima/dopo e indicazione dello stato cloud.

## GUIDE: ricerca assistita da foto
- Aggiunta acquisizione foto tramite fotocamera e selezione dalla galleria.
- Anteprima, rimozione dell'immagine e domanda associata.
- Compressione locale dell'immagine prima dell'invio.
- Edge Function broadcast-guide-ai ora accetta una foto e la invia al modello visivo insieme alla domanda e alle guide disponibili.
- La foto è elaborata per la richiesta e non viene archiviata automaticamente dall'app.

## Note operative
- Per usare l'analisi fotografica, aggiornare/pubblicare la Edge Function Supabase `broadcast-guide-ai` e avere una sessione utente valida e `OPENAI_API_KEY` configurata.
- Importare il backup NextMatch del 3 dicembre dalla schermata Impostazioni > Backup e ripristino. L'importazione è additiva e non cancella i dati già presenti.
- Le due righe anomale da 0,10 € nel backup originale sono mantenute esattamente come fornite: verificare gli importi prima di correggerli.
