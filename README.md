# NextMatch freelance — progetto Android

**Release corrente: 1.3.1** · versionCode 32.

Aprire `README_ANDROID.md` per istruzioni di build e installazione. Il progetto Android contiene gli asset web dell'app in `app/src/main/assets/` e il codice nativo in `app/src/main/java/`.


## v1.0.1
Centro Partite più accessibile dalla Home e dall'Agenda; campi espliciti per squadra casa/ospite, risultato, stato e marcatori; rilevamento più robusto dei lavori sportivi manuali; aggiornamento risultati con ricerca per data anche per eventi storici quando la fonte li conserva; aggiornamento manuale senza attesa del cooldown. La disponibilità di stemmi, risultati e marcatori resta dipendente dalle fonti sportive esterne.


## v1.0.6
Restyling dell'interfaccia e nuova sezione GUIDE: libreria tecnica broadcast per strumenti e workflow, procedure operative, tips & tricks, avvertenze e fonti esterne. Assistente di ricerca locale che abbina le richieste alle guide e apre la scheda più pertinente.


## v1.0.8 — Assistente AI GUIDE
È inclusa la Edge Function `supabase/functions/broadcast-guide-ai`. Per abilitarla segui la sezione dedicata in `SUPABASE_SETUP.md`, imposta il secret `OPENAI_API_KEY` e pubblica la funzione sul tuo progetto. Senza questa configurazione la libreria continua a usare la ricerca locale.

## v1.1.0 — Navigazione GUIDE e aggiornamento archivio partite
La barra mobile mostra sempre Home, Lavori, Agenda, Partite e GUIDE. Il menu Altro raccoglie Economia, Spese, Aziende, Attrezzatura e Impostazioni. L'archivio risultati interroga le fonti configurate all'avvio, all'apertura della sezione Partite, al ritorno in primo piano e ogni sei ore mentre l'app resta aperta. Il controllo manuale e quello per singola partita sono collegati alle funzioni di aggiornamento. Diretta.it rimane un controllo esterno manuale e non viene letta automaticamente. I controlli periodici non girano quando l'app è chiusa; copertura e marcatori dipendono dalle fonti.


## v1.3.1 — Libreria GUIDE ampliata e importazione sicura
La libreria GUIDE comprende 57 schede tecniche e operative in 10 categorie, con ricerca locale, assistente AI collegabile a Supabase e domanda con foto da fotocamera/galleria. L’importazione backup unisce i record per ID senza cancellare i dati locali o quelli cloud non presenti nel backup; l’esito della sincronizzazione viene segnalato separatamente.
