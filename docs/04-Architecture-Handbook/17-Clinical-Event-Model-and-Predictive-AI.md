# 17 — Clinical Event Model, FHIR e Predictive AI (CLIPS)

**Data:** 11 dicembre 2026 (prima versione: 12 novembre 2026) · **Versione:** 2.0  
**Stato:** 📋 specifica target, **non implementata**. Fa eccezione la base di conoscenza clinica (DentalCare Clinical Knowledge, DCK), già in uso in collaudo e in prova  
**Collocazione:** Fase 3 del prodotto (CLIPS), Release 3.x della [Product Roadmap](../03-Product-Roadmap/Product-Roadmap.md). Non coincide con la visione storica di [Release 3.x](../03-Product-Roadmap/Release-3.x.md) (Digital Twin, AI federata, piattaforma multi-ospedale), che resta fuori da CLIPS  
**Documenti di progetto:** [CLIPS — Clinical Intelligence Predictive System](../03-Product-Roadmap/Progetti/2026-11-12-fase-4-clinical-intelligence.md) · [DCK, il componente Clinical Knowledge](../03-Product-Roadmap/Progetti/CLIPS-AnalysisFunctionLLM.md) · [#136 — ricerca ibrida e percorsi clinici strutturati](../03-Product-Roadmap/Progetti/2026-11-23-136-dck-ricerca-ibrida-e-percorsi-clinici.md)

> Questo documento propone un'estensione futura della piattaforma e non descrive funzioni già disponibili, salvo dove lo dice. Per lo stato reale della cartella resta valido il [12 — Modello cartella clinica](12-Clinical-Record-Model.md). Il database attuale è schema-per-tenant, non una singola tabella clinica multi-tenant condivisa.

**Novità della versione 2.0**
- La conoscenza clinica ha un dominio suo: **DCK** è il repository separato delle linee guida previsto dalla versione 1.0, ed è già un servizio a sé. Il Clinical RAG Service lo interroga dietro un'interfaccia astratta (§1.2, §4.2, §4.3, §6.2).
- Due significati di «percorso»: il **Care Pathway del paziente** (CEM) e il **percorso clinico di riferimento** validato in DCK (§2.2).
- Le proposte di CLIPS conservano il testo citato, la revisione delle fonti e la versione del percorso; le decisioni stanno in una tabella append-only (§3).
- `clinic_id` obbligatorio come nelle tabelle del paziente di oggi (§3).
- Ruoli allineati al #126: le funzioni cliniche seguono la qualifica clinica, non la capacità di amministrare (§5).
- Mappature CPG-on-FHIR (§7) e segnali deterministici prima dei modelli (§8.1).
- Nuovo §12: cosa deve essere fatto, per gate e per responsabile.

## 1. Architettura di riferimento

### 1.1 I domini dei dati

CLIPS combina informazioni di natura diversa. Ognuna ha il suo posto, il suo responsabile e le sue regole di accesso, e non si mescola con le altre nello stesso indice o nella stessa richiesta.

| Dominio | Cosa contiene | Dove sta | Dati di pazienti |
|---|---|---|---|
| Cartella clinica (core) | Sedute, episodi, odontogramma, piani, prestazioni, immagini | PostgreSQL, schema `t_*` dell'account; MinIO | Sì: è la fonte di verità |
| Storia clinica derivata (DC-CEM) | Eventi, siti, Care Pathway del paziente, osservazioni | Proiezioni nello stesso schema `t_*` | Sì, derivati dalla cartella |
| Documenti del paziente | Note, referti e documenti indicizzati | pgvector e full text nello schema `t_*` | Sì |
| Conoscenza clinica (DCK) | Linee guida, raccomandazioni, percorsi clinici validati, con citazioni a file e righe | Servizio DCK, fuori dai tenant | No. Oggi è un vincolo organizzativo; con CLIPS lo garantisce la lista chiusa dei campi (§4.3) |
| Modelli predittivi | Feature, dataset versionati, modelli validati | Servizio ML isolato | Pseudonimizzati, solo nel perimetro autorizzato |

~~~mermaid
flowchart LR
  subgraph CORE[DentalCare core]
    F[Frontend Angular] --> B[Spring Boot: RBAC, audit, conferme]
    B --> PG[(PostgreSQL: schema t_* per account)]
    B --> M[(MinIO: immagini e referti)]
    H[Revisione e conferma del medico]
  end
  subgraph STORIA[Storia clinica: DC-CEM]
    O[Transactional outbox] --> W[Clinical Event Projection Worker]
    W --> CEM[Eventi, siti, Care Pathway del paziente, osservazioni]
  end
  subgraph RAGS[Clinical RAG Service]
    R[Retrieval API: domini separati]
    KC[Clinical Knowledge Client: interfaccia astratta, lista chiusa dei campi]
  end
  subgraph DCKBOX[Conoscenza clinica: DCK]
    KA[API evidenze e percorsi] --> KB[(Catalogo CKM: revisioni immutabili, SHA-256)]
    KA --> KP[(Percorsi clinici validati e versionati)]
  end
  PG --> O
  V[(pgvector e full text nello schema t_*)]
  CEM --> R
  R <--> V
  R --> KC
  KC -->|"tipo di percorso, fase, codici"| KA
  KA -->|"evidenze, citazioni, revisione"| KC
  CEM --> X[Feature Extraction]
  X --> P[ML Scoring isolato]
  CEM --> OR[Clinical Orchestrator]
  R --> OR
  P --> OR
  OR --> G[LLM Gateway autorizzato]
  G --> B
  B --> H
  H --> B
  CEM --> FM[FHIR Adapter R4]
  KP -.->|"CPG-on-FHIR"| FM
  FM -. PoC .-> FS[HAPI FHIR JPA con DB separato]
~~~

**Fonte di verità:** tabelle cliniche esistenti in PostgreSQL, schemi `t_*` per **account**; le cliniche/sedi del medesimo account risiedono nello schema e richiedono filtri aggiuntivi. Le tabelle proposte sono **proiezioni/estensioni**, non un nuovo master di cartella. Per i dati preesistenti valgono le regole di finalizzazione/addendum, l'immutabilità degli snapshot e i permessi per ruolo.

### 1.2 Dove sta la conoscenza clinica: DCK

**DentalCare Clinical Knowledge** (DCK; repository `AnalysisFunctionLLM`, nel codice ancora «NotebookLLM») è il componente di conoscenza clinica di CLIPS e il repository separato delle linee guida previsto da questo documento: ogni fonte ha provenienza, data, versione, licenza, specialità e stato di validità. È l'unica parte di CLIPS già in funzione ([pagina di progetto](../03-Product-Roadmap/Progetti/CLIPS-AnalysisFunctionLLM.md)).

**Cosa è oggi**
- Un servizio FastAPI in un contenitore proprio, separato dall'applicazione DentalCare, con rilascio automatico dal suo repository: in collaudo da `staging`; la produzione non è ancora attiva.
- Trasforma le fonti (PDF, Markdown, grafi Graphify) in **bundle CKM** (Canonical Knowledge Model): revisioni immutabili con impronte SHA-256, provenienza di ogni brano e citazioni a file e righe. Una nuova versione di una guida è una nuova revisione, non una sovrascrittura.
- Risponde **solo** sul contesto estratto, con tre logiche di ricerca per fonte: Classica (parole, regole apprese, struttura del CKM), RAG (significato, vettori di un fornitore esterno) e Automatica. Verifica le citazioni dopo la risposta.
- Impara come cercare con un ciclo di apprendimento che cambia solo profili dichiarativi versionati, mai i documenti.
- Serve la chat «Chiedi all'Academy» di DentalCare: il backend lo chiama con un utente di servizio limitato alla guida del prodotto.
- Ha otto fonti in collaudo, fra cui la guida del prodotto e guide cliniche (EFP per la parodontologia, ESE per l'endodonzia, una raccolta di linee guida odontoiatriche da PDF). **Nessuna è validata clinicamente**, e per molte l'uso commerciale non è ancora verificato.

**Cosa sarà in CLIPS**
1. **Corpus scientifico governato** (Stadio 2, gate M3): evidenze citate per un tema o un tipo di percorso, solo da fonti autorizzate e revisioni attive.
2. **Percorsi clinici di riferimento**: raccomandazioni estratte una volta per edizione, validate da un odontoiatra, composte in percorsi versionati (#136 §6).
3. **Spiegazione**: il perché di un passo proposto, con il brano della fonte; le domande fuori dai percorsi.

**Perché sta fuori dai tenant**
- La conoscenza clinica è la stessa per tutti gli account: copiarla in ogni schema non aggiunge sicurezza e moltiplica le versioni.
- Validazione clinica, edizioni e versioni hanno un ciclo diverso da quello della cartella.

**Il punto delicato: i fornitori esterni.** Le chiamate di DCK ai modelli (Claude, OpenAI) e al fornitore di embedding (Cohere o Voyage AI) **non passano dal [gateway LLM NER](14-LLM-NER-Gateway.md)**. Brani delle fonti e domande vanno direttamente ai fornitori, anche fuori dall'UE (voci DPIA D-113…D-118 e D-120). Oggi che DCK non riceva dati di pazienti è un **vincolo organizzativo**: il codice non filtra il testo delle domande, e nella chat libera un dato scritto per errore arriva ai fornitori. Per CLIPS il vincolo diventa un controllo tecnico, la lista chiusa dei campi (§4.3). Anche così i codici inviati sono ricavati dalla cartella di un paziente: come classificarli lo decide il DPO (lavoro A8).

**Cosa DCK non fa:** non conosce tenant, cliniche o ruoli, non calcola rischi, non diagnostica, non propone terapie, non produce probabilità. L'isolamento e le decisioni restano nel core.

## 2. Ontologia operativa e cardinalità

### 2.1 Paziente, denti e siti

- **patient:** entità autorevole già esistente; ID opaco; codice fiscale mai chiave primaria.
- **clinical_site:** nodo anatomico con UUID, patient_id, parent_site_id facoltativo, site_kind, code_system/code, valid_from/to. Nodi: dente naturale, superficie coronale, sito parodontale, radice, canale, regione periapicale, gengiva, tessuto, osso, arcata ecc.
- **FDI ISO 3950:** designazione dentaria; non usare FDI come PK. Conservare *dentition*, esistenza/stato temporale. Denti decidui e permanenti successori non condividono l'identificativo; impianto in sede 36 non è il dente naturale 36.
- **clinical_device:** impianto/restauro/protesi identificabile con ciclo di vita, posizione, dati documentati e relazioni a siti; non confondere anatomia e dispositivo.
- **event_site:** N:N tra evento e localizzazioni, con ruolo della sede (primaria, associata, riferimento).

Le superfici coronali e i **sei siti parodontali di sondaggio** sono concetti differenti; misurazioni e unità sono tipizzate. Eventi senza sito (anamnesi generale) o su più siti (ponte, trauma, reperto diffuso) sono validi.

### 2.2 Encounter, Care Pathway del paziente e percorso di riferimento

La cartella già contiene **clinical_episodes** (#67): una **visita** o un **contatto** con fotografie **entry/exit** append-only; non modificarne la semantica. Le registrazioni di seduta e gli item dei piani sono già collegate secondo le regole del core.

«Percorso» ha due significati, da non confondere:

| | Care Pathway del paziente | Percorso clinico di riferimento |
|---|---|---|
| Cos'è | Un problema clinico di **quel** paziente seguito nel tempo (es. endodonzia del 36 su tre sedute) | La sequenza raccomandata per un tipo di problema, ricavata dalle linee guida (es. trattamento endodontico e controlli) |
| Dove sta | DC-CEM, schema `t_*` dell'account | DCK, catalogo dei percorsi validati |
| Dati di pazienti | Sì | No |
| Chi lo scrive | Il core, dalle registrazioni del professionista | Estrazione da DCK, validazione di un odontoiatra |
| Versioni | Storia degli eventi e delle rettifiche | Una versione per edizione della guida, legata a una revisione del bundle |

Introdurre **care_pathways** per il problema clinico seguito nel tempo, con collegamento N:N (`care_pathway_links`) verso clinical_episodes, procedure, osservazioni ed eventi. Un pathway può essere rivalutato o riaperto, mantenendo storia e motivazione.

Un Care Pathway può dichiarare quale percorso di riferimento segue. La scelta e ogni cambio di versione sono righe nuove di una tabella append-only (`care_pathway_references`), con autore, data e motivo. La versione resta quella scelta dal medico anche se poi esce un'edizione nuova.

### 2.3 Eventi, relazioni e versioni

| Concetto | Campo minimo | Significato |
|---|---|---|
| Identità | event_id, patient_id, clinic_id | Univocità e scope di accesso |
| Classificazione | event_type, clinical_code, code_system, code_version | Semantica verificabile |
| Tempo | effective_at, recorded_at, ingested_at | Quando avvenuto / registrato / derivato |
| Provenienza | source_type, source_id, source_version | Record originale e sua revisione |
| Validità | verification_state, clinical_status, certainty | Fatti/proposte/incertezza distinti |
| Correzione | supersedes_event_id, reason | Rettifica logica senza distruzione |
| Relazioni | event_links (N:N, typed), event_sites (N:N) | Prima/dopo/deriva da/controllo di |
| Audit | author_ref, correlation_id, model_version se AI | Autore e lineage |

La lettura a data T deve poter distinguere **cosa era clinicamente accaduto** da **cosa risultava noto** al professionista in quel momento. Una nota aggiunta oggi su un evento del passato può aggiornare la ricostruzione retrospettiva, ma non deve entrare nel set di feature che simula una previsione fatta in passato.

## 3. Schema PostgreSQL concettuale

**ATTENZIONE:** DDL di riferimento per un nuovo design, **non** script di migrazione eseguibile così com'è. Non sono rappresentate qui tutte le foreign key verso tabelle reali, i vincoli compositi di autorizzazione, i trigger audit e le logiche di patch per tenant. Tali dettagli vanno derivati dall'audit di database/install.sql e dell'inizializzatore delle patch.

**Regola per `clinic_id`.** Come le tabelle del paziente di oggi ([06 §3.1](06-Multitenancy.md): pazienti e anamnesi sono per sede), le tabelle nuove hanno `clinic_id` obbligatorio, ereditato dalla sede del paziente. Eccezioni solo in un elenco esplicito deciso all'audit M0. Dati di un paziente condivisi fra sedi, per esempio nel caso Freelance (#126), sono una decisione da prendere, non la regola.

~~~sql
-- DA CREARE IN OGNI SCHEMA DEL TENANT (es. t_XXXXXXXX),
-- NON in uno schema clinico globale condiviso.

CREATE TABLE care_pathways (
  id UUID PRIMARY KEY,
  patient_id UUID NOT NULL,
  clinic_id UUID NOT NULL,
  pathway_type TEXT NOT NULL,
  status TEXT NOT NULL,
  started_on DATE,
  closed_on DATE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Collegamenti N:N del percorso del paziente.
CREATE TABLE care_pathway_links (
  pathway_id UUID NOT NULL REFERENCES care_pathways(id),
  linked_type TEXT NOT NULL,            -- episodio, procedura, osservazione, evento
  linked_id UUID NOT NULL,
  PRIMARY KEY (pathway_id, linked_type, linked_id)
);

-- Percorso di riferimento seguito: append-only, l'ultima riga vale.
CREATE TABLE care_pathway_references (
  id UUID PRIMARY KEY,
  pathway_id UUID NOT NULL REFERENCES care_pathways(id),
  reference_pathway_id TEXT NOT NULL,   -- percorso in DCK
  reference_pathway_version TEXT NOT NULL,
  chosen_by UUID NOT NULL,
  chosen_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  reason TEXT
);

CREATE TABLE clinical_sites (
  id UUID PRIMARY KEY,
  patient_id UUID NOT NULL,
  parent_site_id UUID REFERENCES clinical_sites(id),
  site_kind TEXT NOT NULL,
  code_system TEXT NOT NULL,
  site_code TEXT NOT NULL,
  dentition TEXT,
  valid_from TIMESTAMPTZ,
  valid_to TIMESTAMPTZ
);

CREATE TABLE clinical_events_v2 (
  id UUID PRIMARY KEY,
  patient_id UUID NOT NULL,
  clinic_id UUID NOT NULL,
  pathway_id UUID REFERENCES care_pathways(id),
  event_type TEXT NOT NULL,
  clinical_code TEXT,
  code_system TEXT,
  code_version TEXT,
  effective_at TIMESTAMPTZ,
  recorded_at TIMESTAMPTZ NOT NULL,
  ingested_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  source_type TEXT NOT NULL,
  source_id TEXT NOT NULL,
  source_version TEXT NOT NULL,
  verification_state TEXT NOT NULL,
  supersedes_event_id UUID,
  event_payload JSONB NOT NULL DEFAULT '{}'::jsonb,
  UNIQUE (source_type, source_id, source_version)
);

CREATE TABLE clinical_event_sites (
  event_id UUID NOT NULL REFERENCES clinical_events_v2(id),
  site_id UUID NOT NULL REFERENCES clinical_sites(id),
  site_role TEXT NOT NULL DEFAULT 'primary',
  PRIMARY KEY (event_id, site_id, site_role)
);

CREATE TABLE clinical_event_links (
  event_id UUID NOT NULL REFERENCES clinical_events_v2(id),
  related_event_id UUID NOT NULL REFERENCES clinical_events_v2(id),
  relation_type TEXT NOT NULL,
  PRIMARY KEY (event_id, related_event_id, relation_type)
);

-- Proposte di CLIPS: immutabili.
CREATE TABLE clinical_intelligence_proposals (
  id UUID PRIMARY KEY,
  patient_id UUID NOT NULL,
  clinic_id UUID NOT NULL,
  pathway_id UUID REFERENCES care_pathways(id),
  proposal_kind TEXT NOT NULL,          -- segnale, richiamo, passo del piano, stima
  payload JSONB NOT NULL,
  evidence_refs JSONB NOT NULL DEFAULT '[]'::jsonb,
      -- per ogni citazione DCK: fonte, revisione del bundle, file, righe,
      -- testo citato e sua impronta SHA-256
  reference_pathway_id TEXT,
  reference_pathway_version TEXT,
  model_id TEXT,                        -- solo per stime di modelli validati
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  CHECK ((reference_pathway_id IS NULL) = (reference_pathway_version IS NULL))
);

-- Decisioni del professionista: append-only.
CREATE TABLE clinical_intelligence_decisions (
  id UUID PRIMARY KEY,
  proposal_id UUID NOT NULL REFERENCES clinical_intelligence_proposals(id),
  decision TEXT NOT NULL,               -- accettata, modificata, respinta
  decision_payload JSONB,               -- contenuto modificato, se modificata
  decided_by UUID NOT NULL,
  decided_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  reason TEXT
);

CREATE INDEX ix_clinical_events_patient_time
  ON clinical_events_v2 (patient_id, effective_at, recorded_at);
CREATE INDEX ix_clinical_events_pathway_time
  ON clinical_events_v2 (pathway_id, effective_at);
CREATE INDEX ix_clinical_events_source
  ON clinical_events_v2 (source_type, source_id);
CREATE INDEX ix_proposals_patient_time
  ON clinical_intelligence_proposals (patient_id, created_at);
~~~

**Regole da completare in implementazione:** FK composite che impediscano legami tra pazienti/cliniche differenti (anche in `care_pathway_links`); rispetto di soft delete e politiche retention; schema mapping per tenant; identità canoniche e terminologie validate; idempotenza anche dopo reprocessing; unicità semantica per sito/tempo; immutabilità dei record validati e addendum anziché UPDATE (proposte, decisioni e riferimenti ai percorsi compresi); test di collisione per i dispositivi impiantati.

Per gli **outcome** non basterà un flag bool: memorizzare definizione dell'evento, data, osservabilità, tempo a rischio, contesto, severità e provenienza. I follow-up censurati devono essere rappresentati esplicitamente. Per le osservazioni quantitative usare tipo, unità UCUM ove pertinente, metodo, lato/sito, autore e data.

## 4. Data pipeline e coerenza

### 4.1 Dalla cartella al CEM

**Pattern raccomandato:** nella stessa transazione applicativa che registra una modifica clinica, scrivere un messaggio nel **transactional outbox** del tenant. Il worker consuma in modo at-least-once, proietta con chiavi idempotenti e marca il checkpoint; i duplicati non devono moltiplicare gli eventi.

~~~mermaid
sequenceDiagram
    participant Dentist as Professionista
    participant API as Spring Boot
    participant DB as Cartella PostgreSQL
    participant Out as Outbox
    participant Worker as Event Projector
    participant CEM as DC-CEM
    participant RAG as Indicizzazione / FHIR
    Dentist->>API: Registra atto clinico
    API->>DB: Salvataggio con controlli
    API->>Out: Evento nella stessa transazione
    API-->>Dentist: Conferma della scrittura originale
    Worker->>Out: Legge evento / checkpoint
    Worker->>DB: Legge record autorevole e sua versione
    Worker->>CEM: Upsert/versione idempotente
    Worker->>RAG: Aggiorna proiezioni derivate
~~~

**Recupero errori:** coda scarti, retry con backoff, dead letter e reconciliation giornaliera; processo di backfill con finestre temporali per tenant e check sui conteggi/hash delle sorgenti; nessun blocco dell'atto clinico se retrieval o FHIR è indisponibile. La latenza del Copilot non deve dipendere da un refresh completo degli embedding.

**Derivazione da ortopanoramica**
1. File originale in MinIO con metadati corretti e integrità verificabile.
2. Servizio di analisi immagini della Fase 2 genera **candidate observations** con regione, modello/versione, score ed eventuale segmento anatomico.
3. Il medico conferma, modifica o rifiuta; **solo la conferma** permette la registrazione come osservazione clinica.
4. Risultato e note conservano i riferimenti all'immagine, all'analisi, all'autore della revisione e all'esame eseguito.

Non assumere che ogni JPG/PNG sia DICOM. **ImagingStudy** è appropriato per imaging strutturato corrispondente a uno studio DICOM; per documenti o immagini non-DICOM prevedere **DocumentReference** e metadata appropriati. Non inviare pixel a FHIR come sostituto dell'archivio immagini.

### 4.2 Dalla linea guida al percorso di riferimento (DCK)

~~~mermaid
flowchart LR
  FON[Linee guida: PDF, Markdown, Graphify] --> CKM[Bundle CKM: revisione, SHA-256, file e righe]
  CKM --> RIC[Ricerca: Classica, RAG, Automatica]
  CKM --> EST[Estrazione delle raccomandazioni, una volta per edizione]
  EST --> VAL[Validazione dell'odontoiatra: conferma, correzione, scarto]
  VAL --> PER[Percorso di riferimento versionato]
  PER --> PUB[Pubblicazione nel catalogo DCK]
  RIC --> API[API evidenze e percorsi]
  PUB --> API
~~~

- **Raccomandazione** in forma fissa: popolazione e condizione; azione e tempi; controindicazioni; forza della raccomandazione e livello dell'evidenza; documento, edizione, pagina e righe della fonte.
- **Validazione:** un odontoiatra conferma, corregge o scarta ogni raccomandazione, con nome e data. Una raccomandazione non validata non entra in un percorso pubblicato e non è evidenza clinica. Si pubblica solo da fonti con licenza verificata per l'uso nel prodotto.
- **Versioni:** una versione del percorso è legata a una revisione del bundle. Una nuova edizione della guida crea una nuova versione del percorso. Anche una correzione della fonte nella stessa edizione crea una revisione nuova del bundle, e le righe possono spostarsi: prima di pubblicare, le citazioni del percorso vanno ricollegate e ricontrollate.
- **Conservazione:** le revisioni citate da proposte di CLIPS non si eliminano, e DCK deve saperne restituire un estratto anche quando non sono più attive (lavoro A9).
- **Apprendimento:** in DCK cambia solo come cercare (profili dichiarativi versionati), mai il contenuto delle fonti. Un errore della fonte si corregge nel documento e poi si ricostruisce il catalogo.

### 4.3 Richiesta di evidenze da CLIPS a DCK

~~~mermaid
sequenceDiagram
    participant Med as Medico
    participant API as Spring Boot
    participant ORC as Clinical Orchestrator
    participant RAG as Clinical RAG Service
    participant DCK as DCK
    Med->>API: Apre la Clinical Intelligence del paziente
    API->>ORC: Contesto autorizzato: tenant, sede, ruolo, paziente
    ORC->>RAG: Fatti dal CEM, richiesta di evidenze
    RAG->>RAG: Documenti del paziente da pgvector, con ACL
    RAG->>RAG: Lista chiusa dei campi, nessun testo libero
    RAG->>DCK: Tipo di percorso, fase, codici, fonti autorizzate
    DCK-->>RAG: Evidenze, citazioni, revisione delle fonti, versione del percorso
    RAG-->>ORC: Due blocchi separati: documenti del paziente ed evidenze DCK
    ORC-->>API: Proposta: fatti, evidenze, eventuale stima validata
    API-->>Med: Anteprima
    Med->>API: Accetta, modifica o respinge
    API->>API: Registra la decisione accanto alla proposta e alle sue citazioni
~~~

- **Interfaccia astratta.** Il Clinical RAG Service parla con DCK attraverso il Clinical Knowledge Client, un'interfaccia sostituibile come quella prevista per il livello vettoriale. La chat dell'Academy resta sul suo client attuale.
- **Lista chiusa dei campi.** Verso DCK vanno solo codici controllati: tipo di percorso, fase, codici di diagnosi e procedura, fonti autorizzate. Mai nome, codice fiscale, date, numeri di cartella o testo libero della cartella. Il controllo sta nel client, non nel prompt.
- **Utente di servizio** distinto da quello dell'Academy, limitato alle fonti cliniche autorizzate. La richiesta di evidenze non salva conversazioni e non alimenta la raccolta dei requisiti (D-116).
- **Degrado.** Se DCK non risponde, la proposta esce con «evidenze non disponibili» e il resto funziona; l'atto clinico non si blocca mai.
- **Interruttore.** Il collegamento si spegne dalla configurazione di DentalCare, come oggi la chat dell'Academy.

## 5. API applicative e sicurezza

**API di DentalCare: proposte, non endpoint esistenti**

| Endpoint | Metodo | Output / controllo |
|---|---|---|
| /api/patients/{patientId}/clinical-timeline | GET | Eventi datati, fonte e accesso autorizzato |
| /api/patients/{patientId}/clinical-timeline/at | GET | Snapshot a T e differenze |
| /api/patients/{patientId}/teeth/{toothId}/timeline | GET | Storia del singolo dente e dei siti |
| /api/patients/{patientId}/care-pathways | GET | Care Pathway del paziente, con il percorso di riferimento e la sua versione |
| /api/patients/{patientId}/clinical-intelligence/evidence | POST | Evidenze in due blocchi separati: documenti del paziente (retrieval del tenant) e conoscenza clinica (DCK). Nessuna scrittura |
| /api/patients/{patientId}/clinical-intelligence/predictions | GET | **Solo** output di modelli validati e autorizzati |
| /api/patients/{patientId}/clinical-intelligence/recall-preview | POST | Proposta di richiamo, mai scrittura automatica |
| /api/patients/{patientId}/clinical-intelligence/confirm | POST | Decisione del professionista, registrata accanto alla proposta, e delega al servizio autorizzato |

**API di DCK**

| Endpoint | Stato | Uso |
|---|---|---|
| `POST /api/chat/ask` | ✅ esiste | Chat libera con citazioni; oggi per la chat dell'Academy |
| `GET /api/llm/status` | ✅ esiste | Stato dei fornitori dei modelli, con lo stato complessivo `overall` |
| `POST /api/evidence/query` | 📋 proposto | Evidenze per tema, tipo di percorso e fase, sulle fonti autorizzate. Risposta: evidenze, testo citato, citazioni, revisione delle fonti, stato di validazione |
| `GET /api/evidence/excerpt` | 📋 proposto | Estratto di una revisione citata, anche non più attiva |
| `GET /api/pathways` | 📋 proposto | Percorsi di riferimento pubblicati, con versioni e stato |
| `GET /api/pathways/{id}/versions/{version}` | 📋 proposto | Un percorso in forma PlanDefinition, con le citazioni di ogni passo |

I nomi degli endpoint proposti sono indicativi; il contratto si fissa al gate M3 ed è distinto dalla chat libera.

**Sicurezza**
- JWT/RBAC esistente, attribuzione della **clinica/sede** e criteri per-paziente a ogni lettura e a ogni job. I job batch non aggirano ruoli, audit, ownership e access policy.
- **Le funzioni cliniche seguono la qualifica clinica** (`providers.role`), non la capacità di amministrare (`is_tenant_admin`, [#126 §5](../03-Product-Roadmap/Progetti/2026-11-03-126-piano-freelance.md)):
  - il Copilot clinico è dei soli medici (#74), igienista esclusa; per le proposte di CLIPS che informano diagnosi e terapia vale lo stesso (**da confermare**);
  - segreteria e titolare senza qualifica clinica non ricevono parametri clinici, punteggi, evidenze riferite a un paziente né proposte;
  - il titolare che è anche dentista o igienista ha i diritti della sua qualifica.
- CLIPS non unisce storie cliniche di account diversi; i rapporti di titolarità nell'attività freelance restano una questione aperta (§13).
- Ogni chiamata a un modello esterno da CLIPS usa il gateway approvato. DCK chiama i suoi modelli senza gateway: per questo verso DCK vanno solo i campi della lista chiusa (§4.3).
- I log tecnici non conservano testo clinico in chiaro.

## 6. Ricerca: tre domini separati

Il modello deve recuperare in modo distinto, e mai nella stessa richiesta o nello stesso indice:

| Dominio | Come si cerca | Dove |
|---|---|---|
| Dati strutturati | Query SQL e API deterministiche (es. tutte le procedure sul 36 entro T) | Core e CEM |
| Documenti del paziente | Retrieval semantico/full-text con ACL e filtro clinica/paziente applicati **prima** della risposta | pgvector nello schema `t_*` |
| Linee guida scientifiche | Evidenze citate e percorsi di riferimento, da fonti con fonte, data, versione, licenza, specialità e stato di validità | DCK |

### 6.1 Documenti del paziente: pgvector per tenant

~~~sql
-- Esempio locale allo schema tenant: dimensione VECTOR da allineare
-- esattamente al modello embedding scelto (768 è solo dimostrativo).
-- L'estensione la crea una volta l'amministratore del database,
-- non il ruolo applicativo.
CREATE EXTENSION IF NOT EXISTS vector;
CREATE TABLE clinical_document_chunks (
  chunk_id UUID PRIMARY KEY,
  patient_id UUID NOT NULL,
  clinic_id UUID NOT NULL,
  document_id UUID NOT NULL,
  source_version TEXT NOT NULL,
  content_hash TEXT NOT NULL,
  chunk_text TEXT NOT NULL,
  embedding VECTOR(768) NOT NULL,
  embedding_model TEXT NOT NULL,
  indexed_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX ix_chunks_filter
  ON clinical_document_chunks (clinic_id, patient_id);
CREATE INDEX ix_chunks_hnsw
  ON clinical_document_chunks USING hnsw (embedding vector_cosine_ops);
~~~

L'esempio **non** è una migrazione pronta all'uso: definire l'ACL completa, l'identità reale dei documenti, la chiave di cifratura applicabile e la strategia di retention prima dell'esecuzione. Evitare un singolo indice ANN condiviso da tutti i tenant, che può peggiorare isolation/recall. Verificare il comportamento dei filtri e la possibilità di scansioni iterative HNSW. Configurare un service account a privilegi minimi.

**Embedding dei documenti del paziente:** con un modello approvato per dati sanitari, attraverso il gateway o in locale, dopo la DPIA. **Non** con il fornitore esterno di DCK, che riceve brani delle linee guida e domande senza alcun filtro sui dati di pazienti.

**Benchmark richiesto:** N di chunk e dimensione, percentili p50/p95, QPS concurrent, recall@K contro ricerca esatta, CPU/RAM/IO, qualità filtri, dimensioni indici e impatto sul DB transazionale. **Qdrant** è opzione condizionata ai risultati: non viene introdotto nell'MVP per il solo volume del database sanitario.

### 6.2 Linee guida scientifiche: DCK

- **Logiche di ricerca per fonte:** Classica, RAG o Automatica (domanda con un codice di raccomandazione → Classica, altrimenti la logica principale della fonte). Per ogni domanda e fonte risponde una sola logica, mai una fusione.
- **Misure** (#136 §3 e §8): prima dell'implementazione, con l'instradamento per fonte e domanda, le frasi chiave entrano nel contesto in 162–163 casi su 163, contro 153 della sola Classica; dopo l'implementazione, 167 su 169 con l'Automatica contro 156 della Classica. Avvertenza della fonte: la Classica era stata addestrata su quegli stessi casi.
- **Vettori:** un fornitore esterno alla volta (Cohere `embed-v4.0` oppure Voyage AI), dietro un'interfaccia sostituibile. Un pgvector di CLIPS può prenderne il posto per il corpus scientifico, in uno schema separato e senza PHI (ADR-04-02), se i benchmark lo giustificano.
- **Misura senza modello:** ogni modifica della ricerca si accetta solo se non peggiora il banco di prova (frasi chiave nel contesto e file atteso citato).
- **Citazioni:** fonte, file, righe e revisione del bundle; verificate dopo la risposta.

## 7. FHIR R4: mappature

| DC-CEM / core / DCK | Risorsa FHIR R4 | Considerazioni |
|---|---|---|
| Paziente | Patient | ID logico e riferimenti senza chiavi significative |
| Professionista/sede/account | Practitioner / PractitionerRole / Organization / Location | Separare identità, ruolo e luogo |
| Visita o contatto | Encounter | Mappare gli episodi visita/contatto esistenti, senza alterarli |
| Diagnosi | Condition | Codice, stato, onset, sede anatomica |
| Procedura | Procedure | Prestazione eseguita, autore, data e sede |
| Misurazione di sondaggio | Observation | Valore+unità+metodo+bodySite; differenziare i sei punti |
| Anatomia paziente-specifica | BodyStructure, codifiche e profili | Usare dove appropriato, non duplicare dente naturale/impianto |
| Trattamento pianificato | CarePlan / ServiceRequest | Piano vs richiesta di prestazione; categoria o profilo distinti dal Care Pathway |
| Appuntamento | Appointment | Agenda distinta da procedura svolta |
| Ortopanoramica DICOM | ImagingStudy | Metadati e riferimenti alle istanze originali |
| Referto | DiagnosticReport | Risultati e interpretazione dell'esame |
| Documento esterno / file | DocumentReference | Metadati e riferimenti al file |
| Provenienza della registrazione | Provenance | Origine, autore, atti di mapping |
| Percorso di riferimento (DCK) | PlanDefinition, ActivityDefinition, profili [HL7 CPG-on-FHIR](https://hl7.org/fhir/uv/cpg/) | Una versione per edizione. Fonti della risorsa in `relatedArtifact`, fonti di ogni passo in `action.documentation`; pagina e righe in `citation` o `label`. Forza e qualità dell'evidenza con le estensioni CPG `cpg-strengthOfRecommendation` e `cpg-qualityOfEvidence` |
| Care Pathway del paziente | CarePlan con categoria propria e `instantiatesCanonical` nella forma `url|version`, più Condition, Procedure e Observation; da valutare EpisodeOfCare per il raggruppamento nel tempo | Non esiste un mapping universale tabella-risorsa 1:1 |

**HAPI FHIR JPA PoC:** container isolato con PostgreSQL separato, dati **sintetici**, API non pubbliche; sincronizzazione inizialmente monodirezionale da DentalCare. Definire namespace, profili, versioni e validazione. Non introdurre scritture bi-direzionali senza un'autorità chiara e risoluzione dei conflitti. Lo starter HAPI non comprende sicurezza e audit enterprise pronti per uso reale. Le PlanDefinition dei percorsi di riferimento non contengono dati di pazienti e si possono provare nel PoC fin dal primo percorso validato.

## 8. ML: specifica delle stime

### 8.1 Prima dei modelli: segnali deterministici

Due famiglie di segnali, senza alcuna percentuale:
- **dal percorso di riferimento:** confrontando il Care Pathway del paziente con la versione del percorso che segue, controlli previsti non registrati, fasi saltate, intervalli superati, interventi non conclusi. Ogni segnale porta la citazione del passo del percorso;
- **dalla cartella, senza percorso:** parametri peggiorati e follow-up mancanti, come nel progetto CLIPS (§2).

Ogni segnale porta i fatti di cartella che lo generano e resta una proposta da confermare. Si costruiscono e si misurano su dati sintetici nel gate M3, dopo il primo percorso validato; arrivano al medico solo con il gate normativo di M7, perché sono già informazioni cliniche individualizzate.

### 8.2 Endpoint e unità di osservazione

Ogni esperimento formalizza **target**, unità, data indice, covariate disponibili alla data indice, inclusioni/esclusioni, orizzonte e definizione della complicanza. I trattamenti di confronto non sono automaticamente randomizzati: non interpretare correlazione come efficacia causale.

**Esempio endodontico:** unità = percorso su dente naturale; endpoint = ritrattamento non programmato entro 24 mesi; il denominatore include solo procedure con follow-up osservabile o applica tecniche di survival per la censura. Distinguere terapie in più sedute, controlli e re-interventi programmati.

### 8.3 Dataset e qualità

- Feature registry con sorgenti e definizioni; test di disponibilità a T.
- Estrazione su finestre cronologiche e separazione a livello paziente; evitare leakage fra visite dello stesso paziente.
- Validazione per clinica/sede e, se possibile, per centro esterno; documentare eterogeneità cliniche.
- Esito ignoto ≠ negativo, follow-up irregolare e registrazioni tardive gestiti formalmente.
- Baseline clinica e regressione logistica prima di boosting; per tempo-evento survival appropriata.
- Report AUROC/AUPRC, calibrazione, Brier, falsi positivi, intervalli e utilità della decisione; per survival c-index e metriche time-dependent.
- Versionamento degli split/dataset, model card, approval workflow, score fuori dominio bloccato.

### 8.4 Contratto di inferenza (schematico)

~~~json
{
  "patientRef": "opaque-patient-id",
  "target": "unplanned_endodontic_retreatment",
  "indexDate": "YYYY-MM-DD",
  "horizonMonths": 24,
  "modelId": "model-version-approved",
  "result": {
    "status": "insufficient_data_or_validated_score",
    "probability": null,
    "calibrationInfo": null,
    "warnings": ["example_only"]
  },
  "lineage": {
    "featureSnapshotId": "opaque-id",
    "predictionId": "opaque-id"
  }
}
~~~

**L'output sopra è solo un esempio di contratto e non un punteggio medico.** In assenza di validazione la probabilità rimane null. Il provider LLM non può scrivere valori di probabilità nello storage delle predizioni, e DCK non produce probabilità.

## 9. Sicurezza, conformità e governance

La presenza di informazioni cliniche predittive individualizzate può dare alla funzione una **destinazione medica** MDR, indipendentemente dal fatto che il dentista approvi il suggerimento. Prima di ogni claim/uso clinico: classificazione del software (MDR, regola 11 ove applicabile), processo qualità, valutazione clinica, documentazione di rischio, applicazione AI Act, DPIA/ROPA/DPA e governance del training. Qualsiasi pilota con pazienti reali richiede previa valutazione giuridica e clinica.

**Conoscenza clinica**
- Oggi nessuna fonte di DCK è validata clinicamente, e DCK non è autorizzato all'uso clinico.
- Lo stato «rivisto» di una relazione o di una raccomandazione richiede revisore, data e citazioni.
- Una base di raccomandazioni validate e versionate, ognuna con la sua fonte, è più facile da documentare e verificare per il MDR di una ricerca che si ritara da sola (#136 §6).
- I flussi di DCK verso i fornitori esterni sono nel registro DPIA (D-113…D-118 e D-120); il collegamento CLIPS→DCK richiede una voce nuova prima dell'attivazione. Le voci di CLIPS sono D-105…D-109 ([addendum DPIA](../06-Compliance/Fase-4-Clinical-Intelligence-DPIA-Addendum.md)).

**Controlli obbligatori:** segregazione fra account e cliniche; accesso per ruolo e qualifica clinica; audit non modificabile; protezione MinIO; interruzione dei fornitori AI non autorizzati; registri versione modello, versione del percorso e decisione; no PHI nei log; lista chiusa dei campi verso DCK; data retention, export e diritto di accesso; kill switch e rollback. Non convertire il consenso alla prestazione in autorizzazione generica al training.

## 10. Deployment previsto e osservabilità

Target da validare: stack Docker su infrastruttura Proxmox esistente, orchestrato con Docker Compose/Portainer, namespace/logica di progetto indipendente.

**Già installato**
- **DCK** (DentalCare Clinical Knowledge): contenitore proprio, rilascio automatico dal suo repository, in collaudo. La produzione non è ancora attiva: in produzione la chat dell'Academy usa ancora il servizio precedente.

**Servizi proposti, non ancora installati**
- clinical-event-projector (worker + outbox consumer);
- clinical-rag-service (retrieval dei documenti del paziente e Clinical Knowledge Client verso DCK);
- clinical-intelligence-api (orchestratore: compone fatti, evidenze, segnali e stime);
- clinical-ml-service (training **separato** dall'inferenza per risorse e permessi);
- clinical-fhir-adapter (facoltativo per API di interoperabilità);
- hapi-fhir-jpa + postgresql-fhir (solo sandbox PoC);
- MLflow/model registry se scelto, con controllo autorizzazioni;
- monitoring e audit integrati nel sistema operativo esistente.

**DCK prima di CLIPS.** Oggi DCK gira con un solo processo; in modalità CLI avvia un processo del modello per ogni risposta, e la ricerca classica serve al massimo due richieste alla volta. Non è pronto per molte richieste insieme. Prima dello Stadio 2 in esercizio servono limiti di concorrenza, stato fuori dal processo dove serve e la chiusura dei punti di sicurezza aperti (proposta #137).

Separare ambiente demo/collaudo/produzione, segreti in secret management, subnet private, backup e test restore. Non pubblicare porte dei servizi ML/FHIR/DCK; ingresso tramite backend autorizzato. La collocazione host/VM/container e il dimensionamento CPU/GPU vanno decisi dopo misure e senza divulgare indirizzi interni nel wiki pubblico.

**SLO da definire:** p95 retrieval, evidenze DCK e prediction; tasso di errori worker; ritardo proiezioni; accuratezza del backfill; completezza outcome; disponibilità di DCK e dei suoi fornitori; drift; calibrazione periodica; anomalie ACL e incidenti. Per job predittivi batch preferire esecuzione controllata e auditata.

## 11. Criteri di accettazione tecnici

1. Riprodurre timeline a date passate su dati sintetici, comprese correzioni note solo successivamente.
2. Eseguire replay degli stessi outbox event N volte senza record duplicati.
3. Negare accesso cross-tenant, cross-clinica, alla segreteria e al titolare senza qualifica clinica a tutti gli endpoint clinici e ai job; negare all'igienista le funzioni riservate ai medici.
4. Preservare e verificare provenienza da record cartella e immagine MinIO.
5. Distinguere dente 75 e 35, impianto in posizione 36, sei siti parodontali, più superfici, siti senza dente.
6. Test di retrieval con filtro paziente + ruolo e prompt injection su contenuti recuperati.
7. FHIR validator su bundle sintetici e resilienza del gestionale a HAPI non disponibile.
8. Nessuna scrittura terapeutica da servizio ML/LLM senza approvazione professionale registrata.
9. Un modello non validato / dati insufficienti restituisce «nessuna stima».
10. Restore, rollback, cancellazione logica, audit trail e change management dimostrati.
11. Le richieste verso DCK contengono solo i campi della lista chiusa: un test con dati sintetici che prova a far passare nome, codice fiscale, date o testo libero viene respinto dal client.
12. Ogni evidenza mostrata al medico ha fonte, revisione e righe, e la verifica delle citazioni di DCK la conferma.
13. Una proposta decisa conserva testo citato, citazioni e versione del percorso: dopo una nuova edizione o revisione della guida si rilegge com'era.
14. Con DCK spento o irraggiungibile CLIPS mostra «evidenze non disponibili» e il resto funziona.
15. Un percorso di riferimento non si pubblica e non genera segnali se un passo non è validato da un odontoiatra o se la licenza della fonte non è verificata per l'uso nel prodotto.

## 12. Cosa deve essere fatto

I gate M0–M8 e gli stadi sono quelli del [progetto CLIPS](../03-Product-Roadmap/Progetti/2026-11-12-fase-4-clinical-intelligence.md) (§12): Stadio 1 = M0–M2, Stadio 2 = M3–M4, Stadio 3 = M5–M8. Nessuna data promessa.

### 12.1 Si può iniziare subito, senza dati di pazienti

| # | Lavoro | Chi | Prodotto | Criterio di uscita |
|---|---|---|---|---|
| A1 | Contratto «evidenze per percorso»: richiesta (tipo di percorso, fase, codici, fonti), risposta (evidenze, testo citato, citazioni, revisione, stato di validazione), errori. Utente di servizio dedicato; nessuna conversazione salvata né raccolta dei requisiti | DCK | Schema JSON, endpoint, test | Le risposte restano ancorate alle citazioni; senza evidenze lo dice |
| A2 | Prototipo di estrazione strutturata su una guida (#136, passo 3; proposta: SDCEP 2022, anticoagulanti) | DCK e un odontoiatra | Raccomandazioni estratte e validate | Misura del lavoro umano per un percorso validato |
| A3 | Validazione clinica in DCK: stato di ogni raccomandazione (proposta, validata, scartata), revisore e data; licenza della fonte verificata; si pubblica solo il validato | DCK | Flusso e registro delle validazioni | Criterio 15 rispettato |
| A4 | Percorso di riferimento come PlanDefinition/ActivityDefinition con le fonti di ogni passo | DCK | Esportazione e validazione | Il primo percorso passa il validatore FHIR con i profili CPG |
| A5 | DCK pronto al carico: limiti di concorrenza, processi dei modelli limitati, punti di sicurezza aperti (#137) | DCK | Prove di carico e correzioni | Obiettivi di p95 e di errori fissati e rispettati |
| A6 | DCK in produzione al posto del servizio precedente | DCK | Rilascio di produzione | Chat dell'Academy in produzione su DCK |
| A7 | Clinical Knowledge Client nel Clinical RAG Service: interfaccia astratta, lista chiusa dei campi, interruttore, timeout e degrado | Core DentalCare | Client e test negativi | Criteri 11 e 14 superati su dati sintetici |
| A8 | Voce DPIA del collegamento CLIPS→DCK, compreso l'inoltro dei codici ai fornitori di DCK | DPO | Voce nel registro | Parere del DPO |
| A9 | Revisioni citate conservate: una revisione del bundle citata da CLIPS non si elimina, e se ne legge un estratto anche quando non è più attiva | DCK | Regola di conservazione ed endpoint | Criterio 13 superato |

### 12.2 Per gate

| Gate | Core DentalCare | DCK | Clinici, DPO e legale |
|---|---|---|---|
| M0 — Audit | Inventario tabelle, volumi, flussi; eccezioni a `clinic_id`; data dictionary; stato di #126 S1 e #18 Blocco 1 | Inventario delle fonti cliniche: licenza, edizione, data, stato di validazione | Scelta dei primi percorsi e degli endpoint clinici |
| M1 — CEM | Migrazioni per tenant, `care_pathways` con collegamenti e riferimenti, test di isolamento | Identificativi stabili dei percorsi e regole di versione | — |
| M2 — Timeline | Proiezioni, outbox, backfill, Temporal Odontogram | — | Verifica delle ricostruzioni su casi sintetici |
| M3 — RAG | Retrieval dei documenti del paziente (pgvector), Client verso DCK (A7), proposte e decisioni; segnali deterministici in prova su dati sintetici (§8.1) | Contratto A1 in esercizio; almeno un percorso validato (A2, A3); A9 | Voce DPIA (A8); revisione clinica del percorso |
| M4 — FHIR PoC | Adapter, CarePlan con `instantiatesCanonical` su dati sintetici | PlanDefinition dei percorsi validati (A4) | Scelta go/no-go del server FHIR |
| M5 — ML Data | Coorte, feature, etichette, qualità | Versioni dei percorsi usate nelle etichette | Definizione clinica degli outcome |
| M6 — Model validation | Baseline, boosting/survival, calibrazione, shadow mode | — | Verifiche cliniche e soglie |
| M7 — Clinical UI | Anteprima con fatti, segnali, evidenze citate e stime; decisione registrata | Spiegazione dei passi con il brano della fonte | Gate MDR, AI Act e GDPR, anche per i segnali |
| M8 — Operations | Drift, revalidation, incidenti, rollback | Nuova edizione o revisione di una guida → nuova versione del percorso e nuova validazione; monitoraggio dei fornitori (`/api/llm/status`) | SOP e formazione |

### 12.3 Dipendenze

- A1 e A7 vanno insieme: il contratto è lo stesso dalle due parti.
- A2 precede A3 e A4: senza un percorso estratto non c'è niente da validare né da esportare.
- A5 e A6 precedono lo Stadio 2 in esercizio, non i prototipi.
- I segnali deterministici richiedono M1, M2 e almeno un percorso validato, non M5–M6; arrivano al medico solo con M7.
- La regola dei ruoli (§5) presuppone il #126 S1 (qualifica clinica separata dalla capacità di amministrare, rilasciata con Oravelys 0.10.0) e il #18 Blocco 1 (segregazione della segreteria lato server); M0 ne verifica lo stato.
- Nessun dato reale verso CLIPS o DCK prima di A8 e dei gate normativi.

## 13. Questioni aperte

- Guida e odontoiatra per il prototipo di estrazione (A2).
- Primi endpoint clinici in base ai dati realmente disponibili e a protocolli validati da odontoiatri.
- Terminologie, sistema FDI/ISO 3950 e profili FHIR odontoiatrici governati; codici dei tipi di percorso condivisi fra CEM e DCK.
- Proposte di CLIPS riservate ai medici o aperte anche all'igienista per la sua area.
- Eventuali dati di un paziente condivisi fra sedi dello stesso account (oggi nessuno).
- Classificazione, per il DPO, dei codici clinici inviati a DCK e da DCK ai suoi fornitori.
- Modello di embedding per i documenti del paziente e sua collocazione.
- Granularità degli esiti e disponibilità del follow-up esterno.
- Rapporti di titolarità nelle attività freelance e tra cliniche/sedi del medesimo account.
- Localizzazione dei servizi ML e benchmarking su volumi reali.
- Decisione sull'eventuale operatività del server FHIR dopo il PoC.
- Valutazione per funzione di qualificazione MDR, classificazione e claim ammissibili.

## 14. Riferimenti

[Progetto CLIPS](../03-Product-Roadmap/Progetti/2026-11-12-fase-4-clinical-intelligence.md) · [DCK, il componente Clinical Knowledge](../03-Product-Roadmap/Progetti/CLIPS-AnalysisFunctionLLM.md) · [#136 — ricerca ibrida e percorsi clinici](../03-Product-Roadmap/Progetti/2026-11-23-136-dck-ricerca-ibrida-e-percorsi-clinici.md) · [#126 — piano Freelance](../03-Product-Roadmap/Progetti/2026-11-03-126-piano-freelance.md) · [12 — Clinical Record](12-Clinical-Record-Model.md) · [06 — Multi-tenancy](06-Multitenancy.md) · [13 — Audit](13-Audit-Trail.md) · [14 — LLM Gateway](14-LLM-NER-Gateway.md) · [Addendum DPIA](../06-Compliance/Fase-4-Clinical-Intelligence-DPIA-Addendum.md) · [Registro DPIA](../06-Compliance/dichiarazioni-dpia.md).

Documentazione di DCK, nel suo repository (privato): `docs/analisi-funzionale.md` e `docs/progettazione-tecnica.md` (§17, «Come DCK alimenta CLIPS»).

[HL7 FHIR R4](https://hl7.org/fhir/R4/) · [HL7 CPG-on-FHIR](https://hl7.org/fhir/uv/cpg/) · [pgvector](https://github.com/pgvector/pgvector) · [HAPI FHIR JPA Starter](https://github.com/hapifhir/hapi-fhir-jpaserver-starter) · [Linee guida MDCG](https://health.ec.europa.eu/medical-devices-sector/new-regulations/guidance-mdcg-endorsed-documents-and-other-guidance_en).
