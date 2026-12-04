# dentalcare-core — Oravelys (DentalCare Pro)

**Ultimo allineamento:** 04/12/2026 · versione **0.8.0** in collaudo · commit `aa768b0`

## Cos'è

Il gestionale e la cartella clinica per studi odontoiatrici, multi-tenant, con assistente AI, segreteria telefonica (Giulia) e Academy e-learning. Dalla 0.6.0 (01/12/2026) si chiama **Oravelys**; i nomi tecnici restano `dentalcare` (proposta #173).

## Architettura

Frontend Angular, backend Spring Boot, PostgreSQL con uno schema per tenant, MinIO per i documenti, servizio AI Python per le radiografie, n8n per Giulia. Dalla 0.8.0 la cartella parodontale aggiunge le sue tabelle a ogni schema tenant, create all'avvio senza patch a mano, e un flusso generico «prepara → invia → conferma o restituisci» (pagina «Da confermare») che l'odontogramma provvisorio dell'igienista (#145) riuserà. Dettagli nell'[Architecture Handbook](../../04-Architecture-Handbook/Architecture-Handbook.md), a partire dall'[Overview](../../04-Architecture-Handbook/01-Overview.md); modello della cartella parodontale in [12-Clinical-Record-Model](../../04-Architecture-Handbook/12-Clinical-Record-Model.md).

## Funzioni

Moduli clinici (pazienti, anamnesi, cartella, odontogramma, cartella parodontale, piani di cura, agenda, sedute, storico degli episodi), amministrativi (preventivi, fatturazione, listino, magazzino, richiami, avvisi) e di piattaforma (account e cliniche, utenti e ruoli, Copilot, Academy, ambienti di prova). Dalla 0.7.0 l'odontogramma ha due viste, **schematica** e **anatomica** (disegni per dente con radici e viste occlusali), scelte dal medico e ricordate sul dispositivo; stessi dati, API e database (#139, parte A in collaudo); dalla 0.8.0 si apre sulla vista **anatomica** (#196). Dalla 0.8.0 la **cartella parodontale** (#141, Fase 1, senza AI): esame a sei siti per dente con immissione rapida, indici e controlli, classificazione EFP/AAP 2017 scritta dal dentista, preparazione dell'igienista e conferma del medico (pagina «Da confermare»), confronto, PDF e segno «P» nell'odontogramma; per medici e igienisti, non per la segreteria. Stato per release in [Release 1.x](../../03-Product-Roadmap/Release-1.x.md) e [Product Roadmap](../../03-Product-Roadmap/Product-Roadmap.md); uso nel [Manuale utente](../../05-Manuale-Utente/README.md), generato dalle lezioni dell'Academy.

## Versione e configurazione

Ogni invio in collaudo avanza la versione: sottoversione per funzioni nuove, correzione per sole correzioni. Il registro delle versioni è nel repo applicativo; qui ne arriva la sintesi, rilascio per rilascio, nello storico.

## Dati e privacy

Registro delle dichiarazioni DPIA e inventario dei flussi AI in [06-Compliance](../../06-Compliance/dichiarazioni-dpia.md). La cartella parodontale (0.8.0, #141) raccoglie dati sanitari del paziente, compresi fattori di rischio (fumo, diabete con HbA1c, perdita ossea): nuovi dati clinici nella cartella, senza AI e senza fornitori esterni. Il team ha previsto una sezione DPIA dedicata con le voci D-123..D-126, **ancora da scrivere nel registro** (vedi il riepilogo della PR). Un reperto dell'analisi AI radiologica **non è una diagnosi e non è stato clinico**: dalla 0.7.1 la revisione dell'analisi non scrive più nell'odontogramma, un reperto AI da confermare non è proposto in «Genera piano di cura», non conta come stato del dente e il Copilot non ne fa preventivi; lo registra il medico, a suo nome (#188 in collaudo; conferma reperto per reperto proposta nella #187). Con la visibilità «per medico» (modalità `per_provider`) il confine sui dati clinici è deciso dal server: un medico apre la cartella solo dei propri pazienti e di chi ha un appuntamento con lui, agli altri risponde 404 (#24, 0.6.4; collaudata il 03/12/2026). Dalla 0.6.9 ogni accesso respinto dal confine lascia un solo rifiuto nel registro degli accessi (#182) e una bozza su un paziente non più visibile resta leggibile e firmabile dal suo autore, senza aprire la cartella (#183); dettaglio in [07-Security](../../04-Architecture-Handbook/07-Security.md).

## Storico

- [Dicembre 2026](storico/2026-12.md)
