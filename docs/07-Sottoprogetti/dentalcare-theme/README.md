# dentalcare-theme — Tema grafico Oravelys

**Ultimo allineamento:** 02/12/2026 · versione **1.0.0** · commit `6e658ba` (punto di partenza di doc-sync)

## Cos'è

Il tema grafico **Oravelys** in un pacchetto da applicare alle applicazioni del mondo Oravelys: palette e token, carattere Inter, loghi, classi CSS di base, variante chiara e scura del menu laterale, script per le icone e per il controllo del contrasto WCAG. Nasce da Oravelys 0.6.0 (rebranding del 01/12/2026).

## Architettura

Token in JSON come fonte, da cui derivano variabili CSS e preset Tailwind (compilato o da CDN); CSS di base `.ov-*` e regole per il tema scuro. Non contiene codice applicativo. Come lo usa il frontend: [Handbook 03](../../04-Architecture-Handbook/03-Frontend.md).

## Funzioni

Due varianti del menu (chiaro, scuro); tema dell'interfaccia (automatico, chiaro, scuro) scelto da chi usa l'applicazione. Regola d'uso: chi applica il tema a una nuova applicazione chiede prima «Tema chiaro o scuro?».

## Versione e configurazione

Versione del pacchetto nel suo changelog. Non ha un collaudo: un rilascio è un push sul ramo `main`.

## Storico

- [Dicembre 2026](storico/2026-12.md) — mese chiuso, con sintesi
