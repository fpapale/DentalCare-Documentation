# dentalcare-clinical-knowledge — DentalCare Clinical Knowledge (DCK/CKM)

**Ultimo allineamento:** 02/12/2026 · in collaudo · commit `a2d5b05` (punto di partenza di doc-sync)

## Cos'è

Il sistema che costruisce la base di conoscenza clinica di Oravelys: trasforma guide e linee guida odontoiatriche in un formato comune (*Canonical Knowledge Model*) con la provenienza di ogni brano, risponde in italiano con citazioni verificabili e impara come cercare in ogni fonte. È la parte di **CLIPS** già in uso (componente Clinical Knowledge): oggi serve la chat «Chiedi all'Academy» di Oravelys. Non è un dispositivo clinico e non riceve dati di pazienti.

## Architettura

Servizio FastAPI in un solo processo, con interfaccia web, motore di ricerca «classico» (parole chiave, regole apprese, sezioni) e logica RAG per fonte; SQLite per utenti, chat e proposte; Redis per i riepiloghi; fonti e indici su file system; modelli Claude o OpenAI per le risposte. Oravelys lo chiama lato server con un utente di servizio. Dettagli in [CLIPS — Clinical Knowledge](../../03-Product-Roadmap/Progetti/CLIPS-AnalysisFunctionLLM.md) e nell'[Handbook 17](../../04-Architecture-Handbook/17-Clinical-Event-Model-and-Predictive-AI.md).

## Funzioni

Consultazione con citazioni, importazione di fonti (anche da PDF), apprendimento e pilota automatico, taratura e verifica, raccolta delle proposte degli utenti dalla chat, visualizzatore dei grafi per gli amministratori. Roadmap in [Release 3.x](../../03-Product-Roadmap/Release-3.x.md) e nel [progetto CLIPS](../../03-Product-Roadmap/Progetti/2026-11-12-fase-4-clinical-intelligence.md); direzione proposta in [#136](../../03-Product-Roadmap/Progetti/2026-11-23-136-dck-ricerca-ibrida-e-percorsi-clinici.md).

## Versione e configurazione

Il collaudo si aggiorna a ogni push sul ramo `staging`, comprese le fonti cambiate; la produzione nascerà dal ramo `master`.

## Dati e privacy

Nessun dato di pazienti verso DCK (vincolo organizzativo). Flussi verso i fornitori di modelli e di embedding nell'[inventario dei flussi AI](../../06-Compliance/inventario-flussi-ai-per-dpo.md) e nell'[addendum DPIA di CLIPS](../../06-Compliance/Fase-4-Clinical-Intelligence-DPIA-Addendum.md).

## Storico

- [Dicembre 2026](storico/2026-12.md)
