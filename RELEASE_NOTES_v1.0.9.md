# NextMatch freelance 1.0.9

## Navigazione e accessibilità
- GUIDE è ora una voce principale sempre visibile nella barra inferiore su smartphone.
- Aggiunto il menu Altro per Economia, Spese, Aziende, Attrezzatura e Impostazioni.
- Le sezioni Spese e Attrezzatura sono ora raggiungibili come pannelli distinti, senza essere reindirizzate erroneamente a Economia.
- La barra mobile usa dimensioni compatte, area sicura Android e menu secondario accessibile.

## Archivio partite e risultati
- I pulsanti di aggiornamento dell'archivio ora eseguono davvero il controllo delle fonti automatiche disponibili invece di aprire Diretta.it.
- Il controllo viene avviato all'apertura dell'app, entrando in Partite, al ritorno in primo piano e ogni 6 ore mentre l'app resta aperta.
- Aggiunto il controllo della singola partita e la visualizzazione dell'ultimo controllo e della fonte individuata.
- Diretta.it resta una verifica esterna manuale; non viene presentata come API automatica.
- I dati del lavoro, i compensi, i pagamenti e gli identificativi esistenti non vengono cancellati o ricreati dal controllo risultati.

## Limiti noti
- Gli aggiornamenti periodici avvengono mentre l'app è aperta/in primo piano; non è implementato un job Android in background quando l'app è completamente chiusa.
- La copertura delle fonti può variare per sport, campionato, stagione e data. Il controllo senza risultato non significa che la partita non sia stata disputata.
- Marcatori e timeline sono disponibili solo quando la fonte li fornisce.
- Non è stato possibile compilare né provare l'APK su un dispositivo in questo ambiente; eseguire il workflow GitHub Actions e poi testare su Pixel.

Versione 1.0.9 · versionCode 28.
