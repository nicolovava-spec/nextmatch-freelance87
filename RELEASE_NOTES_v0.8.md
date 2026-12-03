# NextMatch freelance — v0.8.0

## Redesign dell'interfaccia
- Nuova identità visiva dark navy / blu elettrico / ciano, ispirata a una centrale operativa broadcast.
- Header compatto con marchio e diagonale ascendente mantenuta.
- Dashboard ridisegnata con riepilogo economico, schede KPI e gerarchia più chiara.
- Grafico mensile reale di compensi e spese, calcolato dai dati locali già registrati.
- Navigazione mobile inferiore con accesso rapido a Home, Lavori, Agenda, Economia e menu Altro; pulsante centrale per registrare un lavoro.
- Le sezioni Spese, Aziende, Attrezzatura e Impostazioni restano accessibili dal menu Altro.
- Moduli, schede, filtri e finestre di dialogo riallineati alla nuova grafica.

## Correzione Android
- Insets delle barre di sistema applicati al contenitore esterno del WebView invece che al WebView stesso, per evitare che ora, batteria e icone di sistema coprano l'header.
- Colori delle barre di sistema allineati al nuovo tema.

## Compatibilità
- Conservati gli ID dei controlli e lo schema localStorage `nextmatch-personal-v2`.
- Nessuna migrazione o cancellazione dei dati esistenti.
- `versionCode`: 8; `versionName`: 0.8.0.

## Verifiche
- Sintassi JavaScript controllata con Node.js.
- La compilazione APK deve essere eseguita da GitHub Actions.
