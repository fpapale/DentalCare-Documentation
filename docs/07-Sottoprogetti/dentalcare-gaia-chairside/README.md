# dentalcare-gaia-chairside — Gaia, assistente vocale alla poltrona

**Ultimo allineamento:** 02/12/2026 · versione **0.1.0** (prototipo) · commit `9ffc18d` (punto di partenza di doc-sync)

## Cos'è

Gaia Voice Lab: il laboratorio dell'assistente vocale «a mani libere» per la poltrona (Chairside Voice Agent). Oggi è un prototipo autonomo, **senza collegamento a Oravelys**: interfaccia propria, conversazione vocale con provider intercambiabili e nessuno strumento clinico. L'integrazione nel gestionale (ruolo ASO, seduta come contesto, permessi) è una proposta progettuale da validare, non implementata.

## Architettura

Server Node.js con interfaccia web e adapter per i provider vocali: un mock esplicito per le prove, OpenAI Realtime via WebRTC e una pipeline NVIDIA/Pipecat predisposta ma non ancora validata. Le chiavi restano sul server. Un'immagine container per la rete locale si costruisce a ogni push su `main`. Specifica di riferimento: [Chairside Voice Agent](../../03-Product-Roadmap/Chairside-Voice-Agent-Spec.md); lato prodotto: [Handbook 04 — AI](../../04-Architecture-Handbook/04-AI.md).

## Funzioni

Avvio e fine sessione, conversazione a voce o a testo, interruzione, cambio di provider, prove senza credenziali col mock. In sviluppo: ambienti rumorosi e push-to-talk, riconoscimento di chi parla («segui la mia voce»). ✅ solo in laboratorio; 📋 integrazione con Oravelys proposta.

## Versione e configurazione

Versione 0.1.0 (revisione progettuale 1.2). Non ha un collaudo: un rilascio è un push su `main`, che costruisce l'immagine.

## Dati e privacy

Audio e testo vanno al provider vocale scelto; nessun dato del gestionale, perché non c'è collegamento. Un uso con pazienti reali richiede le voci nel registro DPIA e nell'[inventario dei flussi AI](../../06-Compliance/inventario-flussi-ai-per-dpo.md).

## Storico

- [Dicembre 2026](storico/2026-12.md) — mese chiuso, con sintesi
