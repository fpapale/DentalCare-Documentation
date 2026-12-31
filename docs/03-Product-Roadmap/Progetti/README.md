# Progetti delle proposte

Un documento per proposta del registro (`#NN`), scritto **prima** dello sviluppo e aggiornato con le decisioni del committente. A lavoro fatto si aggiorna anche l'[Architecture Handbook](../../04-Architecture-Handbook/Architecture-Handbook.md).

Nome dei file: `AAAA-MM-GG-NNN-tema.md` (data del documento, numero della proposta).

| # | Documento | Stato |
|---|---|---|
| #18 Blocco 1 | [Valore probatorio della cartella: registro degli accessi, note firmate, separazione dei ruoli, cancellazione logica](2026-11-04-018-blocco-1-valore-probatorio.md) | 📋 approvato il 04/11/2026 |
| #123 | [Prescrizioni farmacologiche a fine seduta — fattibilità](2026-11-03-123-prescrizioni-seduta-fattibilita.md) | 📋 confermata; dal 03/12/2026 nel gate di Fase 1 |
| #126 | [Piano «Freelance»: un professionista, più studi](2026-11-03-126-piano-freelance.md) | 📋 confermata; prezzo e risposta del DPO aperti; dal 03/12/2026 (sera) in lavoro subito dopo la #141 e la #195 (prezzi dei piani in tabella, ✅ in collaudo con la 0.10.0), per presentare l'offerta ai giovani dentisti. Prima parte **S1** (titolare che è anche professionista) ✅ in collaudo con la 0.10.0; **S2** (luogo sulla poltrona) ✅ in collaudo con la 0.11.0; Freelance «in arrivo» nei prezzi (decisione del 09/12/2026) |
| #136 | [Oravelys Clinical Knowledge: lezioni apprese, ricerca ibrida e percorsi clinici strutturati](2026-11-23-136-dck-ricerca-ibrida-e-percorsi-clinici.md) | 📋 proposta (23/11/2026) |
| #141 | [Cartella parodontale, prima versione (Fase 1, senza AI)](2026-12-03-141-cartella-parodontale.md) | 📋 approvato il 03/12/2026; in collaudo con la versione 0.8.0; correzioni (#242) in collaudo con la 0.25.1 |

Documenti collegati in `06-Compliance`: [proposta per il DPO sul piano Freelance](../../06-Compliance/proposta-dpo-126-titolarita-freelance.md).

---

## CLIPS — Clinical Intelligence Predictive System

Fase 3 del prodotto (Release 3.x). Una parte è già in uso: la gestione semantica dei documenti per l'Academy.

📋 [Specifica funzionale, architettura, ADR, roadmap e acceptance criteria](2026-11-12-fase-4-clinical-intelligence.md) — pianificata, non implementata. [Specifica tecnica DC-CEM/FHIR/ML](../../04-Architecture-Handbook/17-Clinical-Event-Model-and-Predictive-AI.md). Componente Clinical Knowledge (Stadio 2 di CLIPS, Fase 3 del prodotto): [AnalysisFunctionLLM](CLIPS-AnalysisFunctionLLM.md). Lezioni apprese e direzione proposta (ricerca ibrida, percorsi strutturati): [#136](2026-11-23-136-dck-ricerca-ibrida-e-percorsi-clinici.md).
