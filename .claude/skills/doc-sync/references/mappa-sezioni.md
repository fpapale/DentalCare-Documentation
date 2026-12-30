# Mappa delle sezioni

Dove va ogni classe di modifica. I percorsi sono relativi alla radice del repo.

## Per classe

| Classe | Livello sottoprogetto | Livello consolidato |
|---|---|---|
| Architetturale | scheda `docs/07-Sottoprogetti/<nome>/README.md`, § Architettura | `docs/04-Architecture-Handbook/` (vedi tabella sotto); `01-Overview.md` se cambia la mappa dei componenti |
| Funzionale | scheda, § Funzioni | `docs/03-Product-Roadmap/Release-*.x.md` (stato delle funzioni), `Product-Roadmap.md` § 22 (roadmap dell'anno), `Progetti/` (stato della proposta) |
| Applicativa | scheda, § Versione e configurazione | di solito solo lo storico; Handbook se cambia un comportamento descritto (errori standard, profili, proprietà) |
| Compliance | scheda, § Dati e privacy | `docs/06-Compliance/` (inventario dei flussi AI, AI Act; il registro DPIA è privato, vedi SKILL.md § 4) |
| Manuale | — | `docs/05-Manuale-Utente/` **solo** rigenerando con `tools/genera_manuale.py` |

Tutte le classi vanno anche nello **storico** (sottoprogetto e consolidato).

## Architecture Handbook: quale capitolo

| Argomento | Capitolo |
|---|---|
| mappa dei componenti, ambienti | `01-Overview.md` |
| Spring Boot, API REST, errori, profili | `02-Backend.md` |
| Angular, tema, interfaccia | `03-Frontend.md` (il tema Oravelys arriva da `dentalcare-theme`) |
| Copilot, prompt, LLM, assistente vocale, CKM lato prodotto | `04-AI.md` |
| radiografie, DICOM | `05-DICOM.md` |
| tenant, account, sedi, billing mode | `06-Multitenancy.md` |
| ruoli, autenticazione, sessione, AI Act/MDR | `07-Security.md` |
| container, CI/CD, MinIO | `08-DevOps.md` |
| procedure di rilascio | `09-Deployment.md` |
| test | `10-Testing.md` |
| cifratura | `11-Data-Encryption.md` |
| cartella clinica, sedute, odontogramma | `12-Clinical-Record-Model.md` |
| registro degli accessi, audit | `13-Audit-Trail.md` |
| LLM NER Gateway | `14-LLM-NER-Gateway.md` |
| docs-service, connettore MCP del manuale | `15-Docs-Service.md` |
| metodo di sviluppo con agenti | `16-Metodo-Sviluppo-Agenti.md` |
| CLIPS, DC-CEM, FHIR, ML predittivo | `17-Clinical-Event-Model-and-Predictive-AI.md` |

Un argomento nuovo che non sta in nessun capitolo: nuovo capitolo `NN-Titolo.md` col numero successivo, aggiunto all'indice in `Architecture-Handbook.md` e nel README.

## Per sottoprogetto

| Sottoprogetto | Dove tocca di solito il consolidato |
|---|---|
| `dentalcare-core` | tutto l'Handbook, Release 1.x/2.x, Progetti, Manuale (generato), Compliance |
| `dentalcare-clinical-knowledge` | `Progetti/CLIPS-AnalysisFunctionLLM.md`, `Progetti/2026-11-12-fase-4-clinical-intelligence.md`, Handbook 04 e 17, Release 3.x, Compliance (inventario dei flussi AI) |
| `dentalcare-gaia-chairside` | `Chairside-Voice-Agent-Spec.md`, Handbook 04, Release 2.x/3.x, Compliance (inventario dei flussi AI) |
| `llm-ner-gateway` | Handbook 14 e 04, Compliance (inventario dei flussi AI, misure art. 32) |
| `dentalcare-skedul-ai` | Handbook 02 (servizio esterno e suo contratto) e 09 (rilascio), Roadmap (integrazione nell'agenda di Oravelys, fasi 2 e 3) |
| `dentalcare-oraint` | Handbook 02 (integrazione in sola lettura), Release 1.x («Andamento dello studio», #142), Compliance (indicatori sul personale) |
| `dentalcare-lab` | solo scheda e storico: è **riservato** (vedi `sottoprogetti.json`) |
| `dentalcare-theme` | Handbook 03 (tema e componenti grafici); Manuale solo tramite le schermate rigenerate di `dentalcare-core` |
