# CLIPS — DentalCare Clinical Knowledge, il componente Clinical Knowledge

**Versione:** 2.0 · **Data:** 11 dicembre 2026 (prima versione: 18 novembre 2026)  
**Progetto:** [CLIPS — Clinical Intelligence Predictive System](2026-11-12-fase-4-clinical-intelligence.md)  
**Specifica:** [17 — Clinical Event Model, FHIR e Predictive AI](../../04-Architecture-Handbook/17-Clinical-Event-Model-and-Predictive-AI.md), versione 2.0: DCK in §1.2, §4.2 e §4.3, lavoro da fare in §12  
**Collocazione:** Fase 3 del prodotto (CLIPS), Stadio 2 — Conoscenza clinica (gate M3-M4)  
**Stato:** in uso in collaudo e in prova (chat «Chiedi all'Academy», otto fonti) · produzione non ancora attiva · base di conoscenza clinica 🔧 in sviluppo (fonti cliniche, apprendimento, logiche di ricerca Classica, RAG e Automatica) · collegamento a CLIPS 📋 pianificato, **non implementato**

> **Nota.** CLIPS è la Fase 3 del prodotto. Gli stadi sono gruppi di gate interni a CLIPS: lo «Stadio 2» è il gruppo M3-M4. La Fase 2 del prodotto è Copilot clinico e OrtopanoramicheAI.

**Novità della versione 2.0** (allineamento al documento 17 versione 2.0)
- DCK è il repository separato delle linee guida e il componente di conoscenza clinica di CLIPS, in un dominio dei dati suo, fuori dai tenant.
- Il Clinical RAG Service chiama DCK attraverso il Clinical Knowledge Client, un'interfaccia astratta con la lista chiusa dei campi (§4).
- Il lavoro da fare sta nel documento 17, §12: lavori A1–A9 e tabella per gate. Questa pagina vi rimanda.
- «Niente dati di pazienti a DCK» descritto com'è oggi, un vincolo organizzativo, e come diventa con CLIPS (§5).
- Fatti aggiornati: otto fonti in collaudo, chat dell'Academy con `CkmClient`, rilascio automatico.

## 1. Cos'è

DentalCare Clinical Knowledge (DCK; repository `AnalysisFunctionLLM`, nel codice ancora «NotebookLLM») è il **componente di conoscenza clinica di CLIPS** e il repository separato delle linee guida previsto dal documento 17 (§1.2): ogni fonte ha provenienza, data, versione, licenza, specialità e stato di validità. È un sistema per la creazione della base di conoscenza clinica, pensato per apprendere i percorsi clinici odontoiatrici a supporto di CLIPS. Oggi serve anche l'accesso alla documentazione del prodotto (chat «Chiedi all'Academy»). È l'unica parte di CLIPS già in funzione; il resto è pianificato, non implementato.

Nell'interfaccia il servizio si chiama **DentalCare Clinical Knowledge**; fino al 21/11/2026 si chiamava «DentalCare Support». È un servizio FastAPI in un contenitore Docker proprio, su un host della rete interna, separato dall'applicazione DentalCare. Si rilascia in automatico dal suo repository: il collaudo si aggiorna a ogni push sul ramo `staging`, fonti comprese. La produzione non è ancora attiva: lì la chat dell'Academy usa ancora il servizio precedente, NotebookLLM.

Il servizio risponde a domande in italiano consultando le sue fonti, già trasformate in un formato comune. Non cerca sul web. Ogni risposta riporta le citazioni delle fonti usate, a file e righe, e le citazioni si verificano dopo la risposta. Non deve ricevere dati di pazienti: oggi è un vincolo organizzativo, non un controllo tecnico (§5).

Il componente deriva da NotebookLLM. In più offre l'importazione delle fonti dall'interfaccia, la raccolta dei requisiti dalla chat (proposte degli utenti, riviste da un amministratore) e un ciclo di apprendimento che migliora la ricerca su ogni fonte.

## 2. Come funziona

1. **Fonti.** Ogni fonte è una cartella con i documenti originali e, secondo il tipo, il grafo o le pagine Markdown. Tutte stanno nel repository di DCK e il rilascio le porta sul server. In collaudo sono **otto**:
   - la guida del prodotto (`Guida_DentalCare_Pro`, le lezioni dell'Academy);
   - quattro fonti cliniche: le linee guida EFP di parodontologia (in due forme, grafo e Markdown), le linee guida ESE di endodonzia e una raccolta di linee guida odontoiatriche convertite da PDF;
   - la guida di DCK stessa e due fonti con la documentazione di progetto di DentalCare.

   **Nessuna fonte è validata clinicamente**, e per molte l'uso commerciale non è ancora verificato. Una fonte nuova si importa dall'interfaccia, anche da una cartella di PDF.
2. **Modello canonico (CKM).** Un provider legge una fonte e la traduce in un formato comune, il *Canonical Knowledge Model*. Il testo, il codice originale e la posizione nella guida restano associati. Ogni revisione è immutabile, verificata con SHA-256, e le revisioni precedenti si conservano: una nuova versione di una guida è una nuova revisione, non una sovrascrittura. Le edizioni della stessa opera sono dichiarate. Oggi esistono i provider per i grafi JSON di Graphify e per i documenti Markdown; i PDF si convertono prima in pagine. Il motore di consultazione non conosce il formato originale.
3. **Ricerca.** Per ogni fonte si sceglie la logica di ricerca, e per ogni domanda e fonte ne risponde una sola. Ogni fonte riceve un budget di contesto.
   - **Classica:** parole chiave, regole apprese e sezioni del documento.
   - **RAG:** ricerca per significato, con vettori calcolati da un fornitore esterno (Cohere o Voyage AI, uno alla volta) e contesto composto con le sezioni del CKM.
   - **Automatica:** una domanda con un codice di raccomandazione va alla classica, le altre alla logica principale della fonte.
4. **Risposta.** Un modello linguistico (Claude oppure OpenAI, scelto dall'amministratore, con il ripiego sull'altro) scrive la risposta **solo** sul contesto recuperato. Se le fonti non contengono evidenze pertinenti, il servizio lo dice e non inventa. Se nessun modello risponde, lo segnala, e chi lo chiama mostra un messaggio di servizio non disponibile.
5. **Memoria.** Le conversazioni restano in un database SQLite nel volume del servizio. La cache è volatile (Redis nel contenitore).
6. **Apprendimento.** Un ciclo automatico genera domande di prova dalla fonte e misura se la ricerca trova i brani giusti. Promuove solo le correzioni generali che non peggiorano i casi già risolti. Cambia solo profili dichiarativi versionati, mai i documenti. Si fa in sviluppo; i profili appresi arrivano in collaudo con il repository.

Una relazione riportata da un grafo non è una validazione clinica: il servizio conserva la semantica dichiarata dalla fonte e non la rafforza.

### API principali

Autenticazione con token JWT, ottenuto con un login. Le fonti visibili dipendono dal profilo dell'utente.

| Endpoint | Uso |
|---|---|
| `GET /health` | Verifica di stato |
| `GET /api/llm/status` | Stato dei fornitori dei modelli |
| `POST /api/auth/login` · `POST /api/auth/logout` · `GET /api/auth/me` | Sessione |
| `GET /api/sources` | Fonti consultabili dall'utente |
| `POST /api/chat/ask` | Domanda: testo, fonti, sessione opzionale, modalità. Risposta con testo, esito (`ok`, nessuna evidenza, modello non disponibile), motore usato, citazioni con la loro verifica e sessione |
| `GET /api/chat/sessions` · `GET/DELETE /api/chat/sessions/{id}` | Cronologia dell'utente |
| `/api/admin/*` | Utenti, fonti, importazione, apprendimento e impostazioni, solo amministratori |

Il servizio rifiuta una fonte non assegnata all'utente (403) e una sessione altrui o inesistente (404). Le API che CLIPS userà (evidenze e percorsi) sono proposte nel documento 17, §5, e non esistono ancora.

## 3. Oggi: la chat dell'Academy

DentalCare usa il servizio per **«Chiedi all'Academy»**. Il percorso è:

~~~mermaid
flowchart LR
  UTE[Utente nell'Academy] --> FE[Angular: chat Academy]
  FE --> BE[Spring Boot: AcademyChatService]
  BE --> CL[CkmClient]
  CL -- utente di servizio, JWT in cache --> DCK[DCK]
  DCK --> G[(Guida_DentalCare_Pro)]
  G --> DCK
  DCK -- risposta e citazioni --> CL
  CL --> BE
  BE --> FE
  MCP[Servizio documentazione: tool ask_academy] -. spento di default .-> DCK
~~~

- Il backend chiama DCK tramite `CkmClient`, con un **utente di servizio** limitato alla fonte **`Guida_DentalCare_Pro`**, in modalità «Caso complesso» e con tono discorsivo. Il token resta nel backend: il browser non lo vede mai.
- La lezione che l'utente sta leggendo si aggiunge alla domanda come contesto. Non cambia la fonte.
- Dalla 0.24.0 di Oravelys (#240, ✅ in collaudo) la risposta si può aprire in una finestra a parte, con domanda e lezioni citate, per leggerla mentre si prova l'applicazione. Il servizio non cambia.
- Il token si tiene in cache per un tempo configurabile; se il servizio lo rifiuta, il client rifà il login una sola volta.
- L'integrazione è **spenta di default** (`app.ckm.enabled=false`). Si accende negli ambienti di collaudo e di prova. Se il servizio o i suoi modelli non rispondono, l'utente vede un messaggio di servizio non disponibile e l'Academy resta consultabile.
- Anche il servizio della documentazione può chiamarlo, con il tool MCP `ask_academy`, sulla stessa fonte e con lo stesso utente di servizio. Anche questo è spento di default.
- Indirizzo, utente e password del servizio sono parametri di configurazione dell'ambiente. Non stanno nel repository.

La chat dell'Academy usa solo la guida del prodotto. DCK però non lavora più solo su quella: le fonti cliniche e di documentazione sono nel catalogo e le consultano, per prova, gli utenti di DCK a cui sono assegnate. Il backend di DentalCare non aggiunge dati di clinica, tenant o pazienti alle domande dell'Academy; il testo che scrive l'utente arriva però a DCK e ai suoi fornitori senza filtri (voce DPIA D-120, §5).

## 4. Domani: Clinical Knowledge nello Stadio 2 di CLIPS

Il documento 17 separa i domini dei dati (§1.1). La **conoscenza clinica** è un dominio a sé: sta in DCK, fuori dai tenant, ed è la stessa per tutti gli account. I **documenti del paziente** stanno invece in pgvector, nello schema `t_*` dell'account, e si cercano nel Clinical RAG Service con i permessi per tenant, clinica, ruolo e paziente. I due domini non si mescolano mai nello stesso indice o nella stessa richiesta.

In CLIPS DCK avrà tre compiti (documento 17, §1.2):
1. **Corpus scientifico governato:** evidenze citate per un tema o un tipo di percorso, solo da fonti autorizzate e revisioni attive.
2. **Percorsi clinici di riferimento:** raccomandazioni estratte una volta per edizione, validate da un odontoiatra, composte in percorsi versionati ed esportate in forma CPG-on-FHIR (documento 17, §4.2 e §7).
3. **Spiegazione:** il perché di un passo proposto, con il brano della fonte; le domande fuori dai percorsi.

### Il flusso

DCK non riceve richieste dal medico né dall'orchestratore: lo chiama **il Clinical RAG Service, attraverso il Clinical Knowledge Client** (documento 17, [§4.3](../../04-Architecture-Handbook/17-Clinical-Event-Model-and-Predictive-AI.md#43-richiesta-di-evidenze-da-clips-a-dck)).

~~~mermaid
flowchart TB
  subgraph OGGI[Oggi]
    A1[Academy DentalCare] --> N1[CkmClient]
    N1 --> S1[DCK]
    S1 --> F1[(Guida del prodotto)]
  end
  subgraph DOMANI[Domani: CLIPS Stadio 2]
    MED[Medico] --> API[Spring Boot: contesto autorizzato]
    API --> ORC[Clinical Orchestrator]
    CEM[Care Pathway del paziente nel CEM] --> ORC
    ORC --> RAG[Clinical RAG Service]
    RAG <--> VEC[(pgvector: documenti del paziente, con ACL)]
    RAG --> KC[Clinical Knowledge Client: interfaccia astratta, lista chiusa dei campi]
    KC -- tipo di percorso, fase, codici, fonti autorizzate --> S2[DCK: API evidenze e percorsi]
    S2 --> SCI[(Catalogo CKM e percorsi di riferimento validati)]
    S2 -- evidenze, citazioni, revisione, versione del percorso --> KC
    RAG -- due blocchi separati --> ORC
    ORC --> UMANO[Anteprima e decisione del medico]
  end
~~~

- **Interfaccia astratta.** Il Clinical Knowledge Client è sostituibile, come l'interfaccia prevista per il livello vettoriale. La chat dell'Academy resta sul suo client attuale.
- **Lista chiusa dei campi.** Verso DCK vanno solo codici controllati: tipo di percorso, fase, codici di diagnosi e procedura, fonti autorizzate. Mai nome, codice fiscale, date, numeri di cartella o testo libero della cartella. Il controllo sta nel client, non nel prompt.
- **Due blocchi separati.** Il RAG restituisce all'orchestratore i documenti del paziente e le evidenze di DCK distinti.
- **Utente di servizio** distinto da quello dell'Academy, limitato alle fonti cliniche autorizzate. La richiesta di evidenze non salva conversazioni e non alimenta la raccolta dei requisiti.

### Collegamenti con CLIPS

| Elemento di CLIPS | Ruolo di DCK |
|---|---|
| **Corpus scientifico governato** | Ogni guida clinica è una fonte con provenienza, versione, data di validità, licenza e stato di revisione. DCK consulta solo le revisioni attive del catalogo CKM e conserva quelle citate da CLIPS, anche quando non sono più attive |
| **Percorso clinico di riferimento** | Sequenza raccomandata per un tipo di problema, ricavata dalle linee guida e validata da un odontoiatra. Una versione per edizione della guida, legata a una revisione del bundle. Sta in DCK e non contiene dati di pazienti |
| **Care Pathway del paziente (CEM)** | Il problema clinico di quel paziente seguito nel tempo (per esempio l'endodonzia del 36 su tre sedute). Sta nello schema dell'account, non in DCK. Può dichiarare quale percorso di riferimento segue, in una versione scelta dal medico. Verso DCK va solo il tipo di percorso e la fase, **mai** l'identità del paziente |
| **Clinical RAG Service** | Cerca i documenti del paziente in pgvector e chiede a DCK le evidenze attraverso il Clinical Knowledge Client |
| **Clinical Orchestrator** | Compone fatti di cartella, segnali deterministici, evidenze di DCK ed eventuali stime validate. DCK fornisce solo il blocco «evidenze citate». Le proposte conservano il testo citato, la revisione delle fonti e la versione del percorso |

### Lavoro previsto

Il lavoro da fare è nel documento 17, [§12 «Cosa deve essere fatto»](../../04-Architecture-Handbook/17-Clinical-Event-Model-and-Predictive-AI.md#12-cosa-deve-essere-fatto): i lavori **A1–A9** che si possono iniziare subito, senza dati di pazienti (§12.1), la tabella per gate **M0–M8** con la parte del core, di DCK e di clinici, DPO e legale (§12.2), e le dipendenze (§12.3). Qui non si ripete.

Di DCK sono A1–A6 e A9; A7, il Clinical Knowledge Client, è del core DentalCare; A8, la voce DPIA del collegamento, è del DPO. I cinque punti della versione 1.1 di questa pagina (corpus governato, contratto stabile, interfaccia astratta, test di non-regressione, registro DPIA) sono confluiti in quei lavori.

## 5. Vincoli

- **Solo dati autorizzati.** DCK consulta fonti documentali approvate. Ogni fonte ha un proprietario, un diritto di uso e una revisione. Un percorso di riferimento si pubblica solo da fonti con licenza verificata per l'uso nel prodotto.
- **Nessun dato di pazienti verso DCK.**
  - **Oggi** è un **vincolo organizzativo**: il codice non filtra il testo delle domande. Nella chat libera un dato scritto per errore arriva ai fornitori dei modelli e degli embedding, anche fuori dall'UE, senza passare dal [gateway LLM NER](../../04-Architecture-Handbook/14-LLM-NER-Gateway.md). Il riepilogo automatico delle richieste manda al modello anche i turni della chat dell'Academy.
  - **Con CLIPS** il vincolo diventa un **controllo tecnico**: la lista chiusa dei campi nel Clinical Knowledge Client (documento 17, §4.3 e criterio di accettazione 11). Anche così i codici inviati sono ricavati dalla cartella di un paziente: come classificarli lo decide il DPO (lavoro A8).
  - **Voci DPIA** dei flussi di DCK nel [registro](../../06-Compliance/dichiarazioni-dpia.md): D-113 (fornitore degli embedding), D-114 (addestramento e conservazione presso il fornitore), D-115 (luogo del trattamento), D-116 (raccolta dei requisiti dalla chat), D-117 (fornitore delle risposte selezionabile e modalità API), D-118 (verifica delle affermazioni con un modello giudice) e D-120 (chat dell'Academy su DCK). Il collegamento CLIPS→DCK richiede una voce nuova prima dell'attivazione (A8). Le voci di CLIPS sono D-105…D-109 ([addendum DPIA](../../06-Compliance/Fase-4-Clinical-Intelligence-DPIA-Addendum.md)).
  - Nessun dato reale verso CLIPS o DCK prima di A8 e dei gate normativi: DPIA aggiornata, valutazione MDR e AI Act, conferma del DPO.
- **Il servizio non decide.** Restituisce evidenze citate. Non calcola rischi, non diagnostica, non propone terapie, non produce probabilità. Le probabilità vengono solo da modelli predittivi validati. Il medico conferma ogni proposta.
- **Fonte non validata non è evidenza clinica.** Un odontoiatra conferma, corregge o scarta ogni raccomandazione, con nome e data; una raccomandazione non validata non entra in un percorso pubblicato. Oggi nessuna fonte è validata clinicamente, e DCK non è autorizzato all'uso clinico.
- **Isolamento.** DCK non conosce tenant, cliniche o ruoli. L'isolamento per tenant, clinica e ruolo resta nel core DentalCare, che decide cosa inviare.
- **Degrado e interruttore.** Se DCK non risponde, la proposta di CLIPS esce con «evidenze non disponibili» e il resto funziona; l'atto clinico non si blocca mai. L'integrazione si spegne con un parametro di configurazione di DentalCare, senza toccare il resto del prodotto.
- **Rete.** Il servizio non va esposto fuori dalla rete interna senza autenticazione e controlli adeguati. Le sue porte non si pubblicano: si entra dal backend autorizzato.
- **Carico.** Oggi DCK gira con un solo processo e non è pronto per molte richieste insieme. Prima dello Stadio 2 in esercizio servono limiti di concorrenza e la chiusura dei punti di sicurezza aperti (lavoro A5, proposta #137).

## 6. Stato

| Elemento | Stato |
|---|---|
| Chat dell'Academy sulla guida del prodotto | ✅ in uso in collaudo e in prova; spenta di default. In produzione usa ancora il servizio precedente |
| Tool `ask_academy` del servizio documentazione | ✅ disponibile; spento di default |
| Rilascio automatico | ✅ in collaudo, dal ramo `staging`; produzione non ancora attiva (lavoro A6) |
| Modello canonico, provider Graph JSON e documenti, conversione dei PDF | ✅ disponibili |
| Ciclo di apprendimento con pilota automatico | ✅ realizzato; si usa in sviluppo, i profili appresi arrivano in collaudo con il repository |
| Logiche di ricerca Classica, RAG e Automatica | ✅ realizzate il 23–24/11/2026 ([#136](2026-11-23-136-dck-ricerca-ibrida-e-percorsi-clinici.md)); RAG con fornitore esterno, voci DPIA D-113…D-115 |
| Fornitore delle risposte selezionabile (Claude o OpenAI, CLI o API) | ✅ realizzato; voce DPIA D-117 |
| Verifica delle citazioni dopo la risposta | ✅ realizzata; la verifica delle affermazioni con un modello giudice è spenta di default (voce DPIA D-118) |
| Fonti in collaudo | 🔶 otto, fra cui quattro cliniche: presenti per prova, non validate clinicamente |
| Lavori A1–A9 del documento 17, §12 | 📋 pianificati; nessuno è chiuso |
| Collegamento al Clinical RAG Service e al Care Pathway | 📋 pianificato, non implementato |
| Uso clinico | ⛔ non autorizzato |

## 7. Riferimenti

[Progetto CLIPS](2026-11-12-fase-4-clinical-intelligence.md) · [Specifica 17 — CEM, FHIR e Predictive AI](../../04-Architecture-Handbook/17-Clinical-Event-Model-and-Predictive-AI.md): [§1.2 DCK](../../04-Architecture-Handbook/17-Clinical-Event-Model-and-Predictive-AI.md#12-dove-sta-la-conoscenza-clinica-dck), [§4.3 richiesta di evidenze](../../04-Architecture-Handbook/17-Clinical-Event-Model-and-Predictive-AI.md#43-richiesta-di-evidenze-da-clips-a-dck), [§12 cosa deve essere fatto](../../04-Architecture-Handbook/17-Clinical-Event-Model-and-Predictive-AI.md#12-cosa-deve-essere-fatto) · [04 — AI](../../04-Architecture-Handbook/04-AI.md) · [14 — LLM NER Gateway](../../04-Architecture-Handbook/14-LLM-NER-Gateway.md) · [AI Roadmap](../AI-Roadmap.md) · [Addendum DPIA](../../06-Compliance/Fase-4-Clinical-Intelligence-DPIA-Addendum.md) · [Registro DPIA](../../06-Compliance/dichiarazioni-dpia.md) · [Inventario flussi AI per il DPO](../../06-Compliance/inventario-flussi-ai-per-dpo.md) · [#136 — lezioni apprese, ricerca ibrida e percorsi clinici strutturati](2026-11-23-136-dck-ricerca-ibrida-e-percorsi-clinici.md) · [Sottoprogetto dentalcare-clinical-knowledge](../../07-Sottoprogetti/dentalcare-clinical-knowledge/README.md).

Documentazione funzionale e tecnica di DCK, nel suo repository (privato): `docs/analisi-funzionale.md` e `docs/progettazione-tecnica.md` (§17, «Come DCK alimenta CLIPS»).
