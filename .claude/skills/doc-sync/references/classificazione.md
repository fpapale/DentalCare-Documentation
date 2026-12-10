# Classificazione delle modifiche

Ogni modifica del delta va in una o più classi. La classe decide **dove** si documenta (vedi [mappa delle sezioni](mappa-sezioni.md)).

| Classe | Quando | Segnali tipici nel delta |
|---|---|---|
| **Architetturale** | cambia come è fatto il sistema: componenti, confini, flussi tra servizi, modello dati, sicurezza, infrastruttura, rilascio | nuovo modulo/servizio o container; `docker-compose*.yml`, `Dockerfile`, workflow di rilascio; nuove tabelle o colonne, script in `database/`; nuove dipendenze importanti (`pom.xml`, `package.json`, `requirements*.txt`); cambi a autenticazione, ruoli, cifratura, audit; integrazioni esterne (LLM, Retell, MCP, CKM) |
| **Funzionale** | cambia cosa può fare l'utente o cosa promette il prodotto | voci «Funzioni nuove» di `versioni.md`; proposte `#NN` passate a fatte o confermate; nuove pagine, comandi, lezioni dell'Academy; cambi di regole di dominio (piano di cura, sedute, fatturazione, agenda) |
| **Applicativa** | cambia il comportamento a parità di funzioni: correzioni, messaggi, prestazioni, configurazione, versioni | voci «Correzioni» e «Configurazione» di `versioni.md`; nuove proprietà o variabili d'ambiente (solo il nome e lo scopo, mai il valore); patch del database; aggiornamenti di librerie |
| **Compliance** | cambia un trattamento di dati personali, un flusso AI, la conservazione o la prova | dati art. 9 in nuovi flussi; nuovi fornitori o modelli AI; log, registri, firma; testi informativi; voci D-xx nel repo del sottoprogetto |
| **Nessun impatto** | non cambia nulla di ciò che la documentazione descrive | refactoring interno, test, formattazione, commenti, file di sviluppo locale |

Regole pratiche:

- Una modifica funzionale con nuove tabelle è **funzionale e architetturale**: si documenta in entrambi i posti.
- Le correzioni non entrano nell'Architecture Handbook, a meno che cambino un comportamento descritto lì (es. un codice di errore standard).
- Una correzione di sicurezza si documenta **solo a correzione rilasciata** e senza i dettagli sfruttabili: «corretto un controllo dei permessi su …», non come si aggirava.
- In dubbio tra applicativa e nessun impatto: se un utente o un tecnico che legge la documentazione noterebbe la differenza, è applicativa.
