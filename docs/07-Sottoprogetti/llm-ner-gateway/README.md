# llm-ner-gateway — LLM NER Gateway

**Ultimo allineamento:** 02/12/2026 · versione **0.1.0-SNAPSHOT** · commit `6e551af` (punto di partenza di doc-sync)

## Cos'è

Il confine di privacy tra Oravelys e i modelli linguistici in cloud. Riceve le chiamate in formato compatibile OpenAI (`POST /v1/chat/completions`), pseudonimizza in tempo reale i dati personali e sanitari prima di inoltrarle al provider e li ripristina nella risposta. Usa ed estende il modello NER Rizzo-PII.

## Architettura

Gateway Spring Boot (Java) davanti a un servizio NER Python (FastAPI) a doppio motore: il modello `llm-ner-dentalcare-0.3B` e spaCy, con regole di riconoscimento dei formati. Modalità pass-through, telemetria dello stato, container Docker. Dettagli nell'[Handbook 14](../../04-Architecture-Handbook/14-LLM-NER-Gateway.md) e, per il ruolo nel prodotto, nell'[Handbook 04 — AI](../../04-Architecture-Handbook/04-AI.md).

## Funzioni

Pseudonimizzazione e ripristino dei dati personali nelle conversazioni con i modelli, entità estese per il dominio odontoiatrico, strumento di collaudo `llm-gateway-demo` per provare le sostituzioni.

## Versione e configurazione

Versione nel `pom.xml`. Non ha un workflow di rilascio: un rilascio è un push su `main`, poi il server si aggiorna con lo script del repo. La configurazione resta fuori da git.

## Dati e privacy

È una misura tecnica di protezione dei dati (art. 25 e 32 GDPR) per i flussi AI di Oravelys: vedi l'[inventario dei flussi AI](../../06-Compliance/inventario-flussi-ai-per-dpo.md) e il [registro DPIA](../../06-Compliance/dichiarazioni-dpia.md).

## Storico

- [Dicembre 2026](storico/2026-12.md)
