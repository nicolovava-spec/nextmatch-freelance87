# NextMatch freelance 1.0.7

## Assistente AI GUIDE
- Aggiunta Supabase Edge Function `broadcast-guide-ai` con chiamata server-side alla OpenAI Responses API.
- La chiave OpenAI resta nei Supabase Secrets e non viene inserita nell'app.
- L'assistente riceve soltanto la domanda e il catalogo tecnico pubblico della libreria GUIDE; non riceve lavori, compensi, fatture o dati personali.
- Risposta strutturata con testo, massimo quattro ID guida e confidenza; l'app apre direttamente la guida più pertinente quando la corrispondenza è elevata.
- Ricerca locale di ripiego se l'AI non è configurata o non è raggiungibile.
- Richiede login Supabase, deploy della funzione e secret `OPENAI_API_KEY`.

## Note
- La funzione è predisposta con verifica JWT attiva, limite temporaneo per utente e limite di lunghezza input.
- Non è stato possibile deployare la funzione sul progetto Supabase dell'utente né effettuare una chiamata reale: servono accesso al progetto e una API key OpenAI.
