# dentalcare-skedul-ai — SkedulAI, ottimizzatore dell'agenda

**Ultimo allineamento:** 10/12/2026 · versione **0.1.0** · commit `ea1102b` (punto di partenza di doc-sync)

## Cos'è

Il servizio che propone come recuperare il tempo di poltrona rimasto libero nell'agenda di una clinica. Quando un paziente cancella o sposta un appuntamento, o un medico diventa indisponibile, SkedulAI suggerisce quali pazienti ancora da prenotare mettere in quello spazio (voci dei piani di cura, richiami, prime visite) e quali appuntamenti già presi conviene spostare. L'obiettivo è occupare le poltrone con le prestazioni di maggior valore, rispettando la presenza del medico e la disponibilità del paziente. **Propone, non decide**: la segreteria sceglie se e quali proposte eseguire, e ogni azione passa per i controlli abituali di Oravelys. È un servizio esterno a Oravelys: i Copilot lo useranno sempre attraverso il gestionale.

Stato: ✅ fase 1 (il motore) completata e unita nel ramo principale del repo; non è ancora collegato a Oravelys. 📋 Fase 2: integrazione in Oravelys. Fase 3: Giulia chiama i pazienti delle proposte (progetto di dettaglio separato).

## Architettura

Servizio Java (Spring Boot) con il risolutore di vincoli OR-Tools CP-SAT, **senza stato**: non ha un database e non conserva nulla fra una chiamata e l'altra. Oravelys gli invia, con una chiamata sincrona firmata (HMAC), una fotografia anonima dell'agenda della clinica (poltrone, medici, appuntamenti, pazienti da prenotare, regole) e riceve proposte ordinate con i loro indicatori: occupazione prima e dopo, valore aggiunto, spostamenti. Ogni risposta passa una verifica indipendente dei vincoli; a parità di richiesta e di configurazione la risposta è la stessa (seme fisso e limite di tempo deterministico per ogni risoluzione). Il contratto del servizio è alla **versione 1**.

Una console web protetta da password, per chi configura e collauda il servizio, permette di provare il motore su scenari pronti, seguire le ultime chiamate e controllarne lo stato. Il servizio si distribuisce come container e non è mai esposto su Internet. Entrerà nell'Architecture Handbook con l'integrazione in Oravelys: [02 — Backend](../../04-Architecture-Handbook/02-Backend.md) (integrazioni) e [09 — Deployment](../../04-Architecture-Handbook/09-Deployment.md).

## Funzioni

- **Riempire un buco** dopo una cancellazione o un'assenza: proposte alternative fra loro, con prenotazioni di pazienti in attesa e brevi catene di spostamenti.
- **Passata notturna** sui giorni da pianificare: catene di spostamenti indipendenti, eseguibili tutte insieme.
- **Spostamenti obbligati** (per esempio un medico assente): per ogni appuntamento un altro giorno con lo stesso medico, oppure l'indicazione che va gestito a mano.
- Regole per clinica: preavviso minimo, numero massimo di spostamenti per paziente, rinvio massimo, numero di proposte e di azioni per proposta, pesi del punteggio. Le sedute collegate mantengono l'intervallo di giorni dalla seduta precedente.
- Console di prova, registro delle ultime chiamate (senza i dati della richiesta), stato e metriche del servizio.

✅ motore e console (fase 1). Nessuna funzione è ancora visibile in Oravelys: eventi dell'agenda, coda delle proposte, pannello della segreteria, strumenti del Copilot e lista d'attesa delle prime visite arrivano con la fase 2.

## Versione e configurazione

Versione 0.1.0 (fase 1), nel changelog del servizio. Un rilascio è un push sul ramo `staging`, che avvisa questa documentazione; il deploy del container in collaudo arriva con la fase 2. La CI compila e prova il servizio a ogni modifica, con prove di prestazione separate. Prima del collaudo la riproducibilità dei risultati va verificata sulla macchina di installazione. Il segreto della firma e la password della console stanno solo nella configurazione del server, fuori da git.

## Dati e privacy

Al servizio arrivano solo **codici opachi** (clinica, paziente, medico, poltrona, appuntamento), durate, valori economici e vincoli: nessun nome, recapito, diagnosi, dente o descrizione clinica. Non registra il contenuto delle richieste e delle risposte e non conserva dati: il registro della console contiene solo riepiloghi con codici opachi e si azzera al riavvio. I dati sanitari restano in Oravelys. Le nuove strutture dati dell'integrazione (proposte, disponibilità dichiarate dai pazienti, storico degli spostamenti) arrivano con la fase 2 e andranno valutate allora per il [registro DPIA](../../06-Compliance/dichiarazioni-dpia.md).

## Storico

- [Dicembre 2026](storico/2026-12.md)
