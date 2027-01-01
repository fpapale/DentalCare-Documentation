# dentalcare-lab — Oravelys Lab

**Ultimo allineamento:** 30/12/2026 · 📋 in progettazione · commit `c3dd6f6`

## Cos'è

Un'applicazione per i laboratori odontotecnici, collegata a Oravelys ma separata, con dati propri. Il repository raccoglie analisi e progettazione: il codice del prodotto non esiste ancora e nessuna funzione è disponibile.

## Principi di progetto

- I due prodotti si scambiano solo ciò che serve al lavoro, con un contratto comune da definire: nessuno dei due legge il database dell'altro.
- Al laboratorio va un codice del paziente, non il nome.
- Solo funzioni organizzative: il software non suggerisce forma, materiale o idoneità clinica.

## Dati e privacy

Si lavora solo con dati inventati. I ruoli privacy fra studio, laboratorio e piattaforma sono da definire con il DPO prima dello sviluppo.

## Storico

- [Dicembre 2026](storico/2026-12.md) — mese chiuso, con sintesi
