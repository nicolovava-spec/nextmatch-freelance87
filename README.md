# NextMatch freelance — progetto Android

Aprire `README_ANDROID.md` per istruzioni di build e installazione. Il progetto Android contiene gli asset web dell'app in `app/src/main/assets/` e il codice nativo in `app/src/main/java/`.


## v1.0.1
Centro Partite più accessibile dalla Home e dall'Agenda; campi espliciti per squadra casa/ospite, risultato, stato e marcatori; rilevamento più robusto dei lavori sportivi manuali; aggiornamento risultati con ricerca per data anche per eventi storici quando la fonte li conserva; aggiornamento manuale senza attesa del cooldown. La disponibilità di stemmi, risultati e marcatori resta dipendente dalle fonti sportive esterne.


## v1.0.6
Restyling dell'interfaccia e nuova sezione GUIDE: libreria tecnica broadcast per strumenti e workflow, procedure operative, tips & tricks, avvertenze e fonti esterne. Assistente di ricerca locale che abbina le richieste alle guide e apre la scheda più pertinente.


## v1.0.8 — Assistente AI GUIDE
È inclusa la Edge Function `supabase/functions/broadcast-guide-ai`. Per abilitarla segui la sezione dedicata in `SUPABASE_SETUP.md`, imposta il secret `OPENAI_API_KEY` e pubblica la funzione sul tuo progetto. Senza questa configurazione la libreria continua a usare la ricerca locale.
