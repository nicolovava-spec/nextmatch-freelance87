# NextMatch freelance v1.0.1

- Centro Partite raggiungibile con collegamenti dedicati da Home e Agenda, oltre che dal menu Altro.
- Campi espliciti per squadra casa, squadra ospite, risultato finale, stato partita e marcatori nei lavori manuali.
- I lavori sportivi manuali vengono inclusi nell’archivio anche senza ID esterno, quando sono contrassegnati come partita/sport o hanno competizione/dati squadre.
- Migliorato il riconoscimento delle partite già registrate e ampliato l’elenco delle squadre note.
- Aggiornamento manuale non bloccato dal controllo delle ultime sei ore; ricerca risultati anche per date più vecchie, se la fonte conserva lo storico.
- Normalizzazione di più possibili campi API per punteggi, stemmi, marcatori e stato.
- I filtri per città non scartano eventi quando la fonte non fornisce la località.
- Etichetta del comando calendario resa più esplicita.

## Limiti verificabili
I risultati, i loghi e i marcatori dipendono dalla copertura e dalla disponibilità delle API esterne e dalla loro accessibilità dalla WebView Android. Non è possibile garantire risultati o stemmi per ogni campionato. L’assistente incluso è contestuale e locale, non un modello AI generativo remoto. Google Calendar viene aperto tramite l’inserimento evento Android e richiede conferma nell’app calendario scelta.
