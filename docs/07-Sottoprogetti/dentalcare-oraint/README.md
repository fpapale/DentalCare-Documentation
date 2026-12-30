# dentalcare-oraint — OraInt, data warehouse e indicatori

**Ultimo allineamento:** 30/12/2026 · struttura dati versione 2, report versione 1, previsioni versione 1 · 🔨 in sviluppo · commit `211548d`

## Cos'è

Il sistema di supporto alle decisioni di Oravelys: raccoglie ogni notte i dati di gestione degli account, li mette in un database separato e ne ricava gli indicatori per il titolare, i professionisti e la segreteria. Oravelys mostra i risultati nella sezione «Andamento dello studio» (#142).

Stato: 🔨 il caricamento e il primo report funzionano in sviluppo, su account di prova con dati inventati. In Oravelys la dashboard del titolare è ✅ in collaudo dalla 0.22.0 con dati di esempio; il collegamento a OraInt per gli account veri è 📋 da fare.

## Architettura

- **Caricamento:** flussi Apache Hop in un contenitore che parte, carica i dati e si chiude. Legge il database di Oravelys con un utente di sola lettura e tratta solo gli account ammessi.
- **Database separato**, su PostgreSQL, uno per ambiente: un'area di appoggio, il data warehouse e lo schema dei report.
- **Schema dei report:** è l'unica parte che il server di Oravelys può leggere, con un utente dedicato di sola lettura. Account, ruolo e sede li dichiara il server a ogni lettura; senza una dichiarazione valida non esce nessuna riga.
- **Previsioni:** un'applicazione Spring Boot 4.2.1 (Java 25) accanto a Hop, in un contenitore che parte, calcola e si chiude; l'avvio notturno previsto segue il caricamento. Ha uno schema e un utente propri: legge solo le colonne che le servono e scrive solo le previsioni. Un account in errore non ferma gli altri. 🔨 Il codice c'è, approvato solo per lo sviluppo; l'installazione segue le prove del caricamento.
- **Avviso** sull'esito del caricamento notturno, con un flusso n8n.
- **Rilascio:** un push su `staging` aggiorna l'ambiente di sviluppo e non lancia caricamenti; l'immagine delle previsioni si aggiorna a mano. Non esiste ancora un ambiente di collaudo.

## Funzioni

Dodici indicatori definiti, con formula, fonte e visibilità:

- **economici:** fatturato netto, prestazioni eseguite per professionista, residuo da fatturare;
- **pazienti:** preventivi accettati su inviati, visite di controllo prenotate, piani accettati senza appuntamento;
- **agenda:** ore di poltrona occupate, annullati e non presentati, posti liberati e poi riempiti, proposte dell'agenda accettate;
- **qualità d'uso:** lezioni dell'Academy, sedute con tutti gli esiti.

Il primo report, per la dashboard del titolare, usa il fatturato netto e gli appuntamenti annullati o non presentati. Ogni report mostra la data dei dati; accanto a ogni percentuale c'è il numero di casi.

**Chi vede che cosa:** il titolare tutto l'account, il professionista e l'igienista solo i propri numeri, la segreteria solo l'agenda della propria sede, senza importi. L'amministratore della piattaforma non vede questi indicatori.

### Previsioni

🔨 La prima previsione sono le **ore di poltrona occupate nelle prossime quattro settimane intere**, sede per sede. È un calcolo statistico: parte dalle ore già in agenda e aggiunge quelle che di solito si aggiungono o si perdono, viste nelle ultime otto settimane.

- Il metodo si verifica ogni volta sulle settimane passate: se non sbaglia meno della semplice media delle ultime otto, si pubblica la media, e il risultato dice quale dei due è.
- Accanto alla previsione c'è un intervallo, pensato per contenere il valore vero circa 8 volte su 10.
- Se lo storico non basta, la previsione resta vuota e lo stato lo dice.
- Il report delle previsioni è riservato al **titolare**. In Oravelys non si vedono ancora.
- **Limiti:** ferie e festività non sono registrate; gli spostamenti non hanno storico (#224). I dati inventati provano che il calcolo è corretto, non che la previsione sia precisa: questo si misura solo su studi veri.

## Dati e privacy

Nel data warehouse il paziente è un codice calcolato: nome, recapiti e identificativo di Oravelys non ci sono. I report restituiscono solo totali. Il calcolo delle previsioni non legge il codice del paziente, il professionista né le fatture; quando un account viene tolto si cancellano anche le sue previsioni. Oggi i dati sono inventati. Gli indicatori per professionista sono anche dati sul lavoro del personale: la voce del [registro DPIA](../../06-Compliance/dichiarazioni-dpia.md) è ancora da scrivere (numero riservato D-131) e serve prima degli account veri.

## Documenti collegati

- [02 — Backend](../../04-Architecture-Handbook/02-Backend.md), integrazioni.
- [Release 1.x](../../03-Product-Roadmap/Release-1.x.md), «Andamento dello studio».

## Storico

- [Dicembre 2026](storico/2026-12.md)
