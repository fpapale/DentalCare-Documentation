# dentalcare-skedul-ai — SkedulAI, ottimizzatore dell'agenda

**Ultimo allineamento:** 30/12/2026 · versione **0.3.3** in collaudo · commit `72cc30e`

## Cos'è

Il servizio che propone come recuperare il tempo di poltrona rimasto libero nell'agenda di una clinica. Quando un paziente cancella o sposta un appuntamento, o un medico diventa indisponibile, SkedulAI suggerisce quali pazienti ancora da prenotare mettere in quello spazio (voci dei piani di cura, richiami, prime visite) e quali appuntamenti già presi conviene spostare. L'obiettivo è occupare le poltrone con le prestazioni di maggior valore, rispettando la presenza del medico e la disponibilità del paziente. **Propone, non decide**: la segreteria sceglie se e quali proposte eseguire, e ogni azione passa per i controlli abituali di Oravelys. È un servizio esterno a Oravelys: i Copilot lo useranno sempre attraverso il gestionale.

Stato: ✅ fase 1 (il motore) completata; dalla 0.2.0 (10/12/2026) il servizio ✅ gira in collaudo, aggiornato a ogni rilascio. **Dalla 0.11.0 (14/12/2026) Oravelys lo usa**, in collaudo (#203, S1 e S2). Dalla 0.3.0 il contratto ha le «Aggiunte 1.1» concordate con chi progetta l'integrazione lato Oravelys. 🔨 Fase 2, integrazione in Oravelys: ✅ in collaudo il riempimento di un posto liberato, con le proposte nel Copilot; 📋 dopo il go-live le assenze del medico, il calcolo notturno, il pannello delle proposte e la lista d'attesa (S3 e S4). Fase 3: Giulia chiama i pazienti delle proposte (progetto di dettaglio separato).

## Architettura

Servizio Java (Spring Boot 4.2 dalla 0.3.3) con il risolutore di vincoli OR-Tools CP-SAT, **senza stato**: non ha un database e non conserva nulla fra una chiamata e l'altra. Oravelys gli invia, con una chiamata sincrona firmata (HMAC), una fotografia anonima dell'agenda della clinica (poltrone, medici, appuntamenti, pazienti da prenotare, regole) e riceve proposte ordinate con i loro indicatori: occupazione prima e dopo, valore aggiunto, spostamenti. Ogni risposta passa una verifica indipendente dei vincoli; a parità di richiesta e di configurazione la risposta è la stessa (seme fisso e limite di tempo deterministico per ogni risoluzione). Il contratto del servizio è alla **versione 1**, con le **Aggiunte 1.1** dalla 0.3.0: tutte facoltative, una richiesta senza di esse riceve le stesse proposte di prima. La richiesta può portare l'impronta dell'agenda (riportata identica nella risposta, mai registrata), il divieto di spostamenti (solo prenotazioni), un medico preferito ma non obbligatorio per i pazienti in attesa, con il suo peso; i motivi di blocco e di esclusione sono ora codici brevi, mai testo libero (nuovo errore `INVALID_FORMAT`). La risposta dà per ogni proposta un identificativo stabile, il motivo, gli intervalli liberati che riempie e i suoi indicatori; per ogni passo il motivo e i passi da fare prima; per ogni avviso i riferimenti coinvolti. Il contratto indica anche a Oravelys tempi d'attesa e nuovi tentativi.

Una console web protetta da password, per chi configura e collauda il servizio, permette di provare il motore su scenari pronti, seguire le ultime chiamate e controllarne lo stato. Dalla 0.2.0 la console costruisce anche uno scenario **descritto a parole**: un modello AI (Claude o OpenAI, con la CLI o con la chiave API, come nel Clinical Knowledge Manager) trasforma la descrizione in una traccia breve, da cui il servizio costruisce in modo deterministico una sede inventata, l'agenda e la richiesta. Il servizio si distribuisce come container e non è mai esposto su Internet; dalla 0.2.0 un workflow su un runner interno lo ricostruisce e lo sostituisce nel collaudo a ogni push su `staging`, con un controllo di salute, e un ambiente di prova separato si aggiorna a mano. L'integrazione lato Oravelys è in [02 — Backend](../../04-Architecture-Handbook/02-Backend.md) (integrazioni); per il rilascio vedi [09 — Deployment](../../04-Architecture-Handbook/09-Deployment.md).

## Funzioni

- **Riempire un buco** dopo una cancellazione o un'assenza: proposte alternative fra loro, con prenotazioni di pazienti in attesa e brevi catene di spostamenti.
- **Passata notturna** sui giorni da pianificare: catene di spostamenti indipendenti, eseguibili tutte insieme.
- **Spostamenti obbligati** (per esempio un medico assente): per ogni appuntamento un altro giorno con lo stesso medico, oppure l'indicazione che va gestito a mano.
- Regole per clinica: preavviso minimo, numero massimo di spostamenti per paziente, rinvio massimo, numero di proposte e di azioni per proposta, pesi del punteggio. Le sedute collegate mantengono l'intervallo di giorni dalla seduta precedente.
- Console di prova, registro delle ultime chiamate (senza i dati della richiesta), stato e metriche del servizio. Dalla 0.2.0: scenari per livello («Semplice», «Complesso», «Molto complesso», fino a una sede grande di 20 poltrone e 30 medici), legenda dei pesi con esempi di calcolo, scenario descritto a parole; dalla 0.3.1 i campi delle Aggiunte 1.1 e i dettagli delle proposte nei risultati.
- Prova di carico con più sedi contemporanee e relativo report: sulla macchina di collaudo, con 2 CPU, va risolto un calcolo alla volta.

✅ motore e console (fase 1), ✅ in collaudo dalla 0.2.0. In Oravelys, dalla 0.11.0: impostazioni per sede, «Non spostare» e proposte nel Copilot, applicate solo con la conferma di una persona. Pannello della segreteria e lista d'attesa delle prime visite arrivano dopo il go-live.

## Versione e configurazione

Versione 0.3.2, nel changelog del servizio. Un rilascio è un push sul ramo `staging`, che avvisa questa documentazione e, dalla 0.2.0, aggiorna il container in collaudo. Dalla 0.3.1 l'immagine contiene la CLI di Claude (circa 800 MB in più), per lo scenario descritto a parole in modalità CLI; l'utente del container non è root. La CI compila e prova il servizio a ogni modifica, con prove di prestazione separate. Prima del collaudo la riproducibilità dei risultati va verificata sulla macchina di installazione. Il segreto della firma e la password della console stanno solo nella configurazione del server, fuori da git.

## Dati e privacy

Al servizio arrivano solo **codici opachi** (clinica, paziente, medico, poltrona, appuntamento), durate, valori economici e vincoli: nessun nome, recapito, diagnosi, dente o descrizione clinica. Non registra il contenuto delle richieste e delle risposte e non conserva dati: il registro della console contiene solo riepiloghi con codici opachi e si azzera al riavvio. I dati sanitari restano in Oravelys. Dalla 0.3.0 i motivi di blocco e di esclusione sono solo codici brevi: un testo libero, che potrebbe contenere dati del paziente, è rifiutato. Lo scenario descritto a parole della console manda a un fornitore di modelli (Claude o OpenAI) solo il testo scritto da chi collauda, per costruire una sede inventata: non riguarda pazienti reali e non passa da Oravelys. Le proposte salvate in Oravelys sono coperte dalle voci D-127…D-130; le disponibilità dichiarate dai pazienti e lo storico degli spostamenti, non ancora rilasciati, andranno valutati allora per il [registro DPIA](../../06-Compliance/dichiarazioni-dpia.md).

## Storico

- [Dicembre 2026](storico/2026-12.md)
