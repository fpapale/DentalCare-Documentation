---
name: doc-sync
description: Riallinea la documentazione di Oravelys alle modifiche architetturali, funzionali e applicative rilasciate in collaudo dai sottoprogetti (repo dentalcare-* e llm-ner-gateway), aggiorna lo storico mensile (per sottoprogetto e consolidato) e lo stato documentato. Usala dopo un rilascio in collaudo, per la chiusura del mese, o quando chiedono di "allineare la documentazione".
---

# doc-sync: allineamento automatico della documentazione

Questa skill porta la documentazione di questo repo allo stato dell'arte dei sottoprogetti, partendo dal **delta** tra l'ultimo commit documentato e quello appena rilasciato. Gira in due modi:

- **in automatico**, dal workflow `.github/workflows/doc-sync.yml`, che prepara il lavoro in `.doc-sync-run/lavoro.json` e i sorgenti in `_src/<sottoprogetto>/`;
- **a mano**, da Claude Code nella cartella del repo (es. `D:\DentalCare-Pro-Documentation`), con i repo dei sottoprogetti clonati a fianco (`../dentalcare`, `../dentalcare-clinical-knowledge`, …). In questo caso il lavoro si ricava da solo: vedi «Uso locale».

Il risultato finisce sempre in una **PR** da rivedere: questa skill non fa commit, push né PR. Li fa il workflow (o la persona).

## Prima di tutto: regole che non si violano

1. **Il repo è pubblico.** Mai scrivere indirizzi IP o host interni, porte dei server, nomi utente dei server, percorsi di macchine, credenziali, chiavi, token, nomi di variabili segrete con il loro valore, dati reali di pazienti o di clienti, né dettagli di difetti di sicurezza non ancora corretti. Un controllo di accesso ancora scoperto, una «via non coperta», un filtro aggirabile: si cita **solo il numero della proposta** («seguiti in #181–#183, 🔨 in lavorazione»), mai cosa resta aperto e come. Vale per i documenti **e** per il riepilogo della PR, che è pubblico come tutto il resto. In dubbio, si scrive la funzione e non il dettaglio («il collaudo si aggiorna da solo a ogni rilascio», non «sul server 192.168…:8082»). Il workflow blocca la PR se trova IP privati o segreti, ma la responsabilità è tua.
   Se in `sottoprogetti.json` il sottoprogetto ha il campo **`riservato`**, quel limite vale più di ogni altro passo: nella scheda, nello storico, nel riepilogo e nei documenti consolidati va solo ciò che il campo ammette. Se il delta riguarda solo contenuti riservati, si aggiornano commit e data, senza dire che cosa è cambiato.
2. **Il codice dei sottoprogetti è privato.** Si descrive cosa fa e come è fatto, non si copia: niente blocchi di codice sorgente, niente file interi. Nomi di componenti, API pubbliche dell'applicazione, entità del modello dati e numeri di proposta (`#NN`) vanno bene.
3. **Regole del README** (sezione «Come è organizzato e come si aggiorna questo wiki»): leggile ogni volta, valgono più di questa skill. In particolare:
   - `docs/05-Manuale-Utente` è **generato** dalle lezioni dell'Academy: non si modifica a mano, si rigenera (vedi passo 5).
   - `docs/01-*` e `docs/02-*` (fattibilità, business plan, listino) cambiano **solo su decisione del committente**: non toccarli; se un rilascio li rende inesatti, segnalalo nel riepilogo della PR.
   - Termini: **account** (tenant) → **clinica** (= sede) → **poltrona**; mai «Centro», né «Studio» da solo. Il prodotto, e chi lo gestisce, si chiama sempre **Oravelys** (fino al 01/12/2026 «DentalCare Pro»): se una fonte scrive «DentalCare» o «DentalCare Pro», nei documenti si scrive Oravelys. «DentalCare» resta solo in: nomi di repo, file, percorsi, URL, classi e identificatori (`dentalcare-core`, `DentalCareAiTools`, `Guida_DentalCare_Pro`); la sigla **DCK** del componente, che dal 30/12/2026 si chiama **Oravelys Clinical Knowledge** (se una fonte scrive «DentalCare Clinical Knowledge», si scrive il nome nuovo); citazioni testuali e vecchi nomi indicati come tali. Prima di finire, controlla che le righe aggiunte non contengano altri usi.
   - Stato dichiarato: ✅ fatto (dev/collaudo/produzione), 📋 confermato, 🔨 in lavorazione, ⏸️ rimandato. Una funzione non rilasciata non si descrive come presente. Ciò che è in **collaudo** si scrive «✅ in collaudo», non «in produzione».
4. **Italiano** semplice, frasi intere, come il resto del repo. Date in formato `GG/MM/AAAA` nel testo, `AAAA-MM` nei nomi dei file dello storico.
5. **Modifica il minimo.** Aggiorna solo le sezioni toccate dal delta; non riscrivere documenti interi, non cambiare stile o struttura, non «migliorare» testi che non c'entrano. Ogni modifica deve poter essere ricondotta a un commit, a una voce di `versioni.md` o a una proposta `#NN`.

## Input

- `.doc-sync-run/lavoro.json` (in automatico): `{"modalita": "rilascio" | "chiusura-mese", "mese": "AAAA-MM", "oggi": "AAAA-MM-GG", "sottoprogetti": [{"nome", "repo", "ramo", "sorgente", "da", "a", "commit"}]}`. `sorgente` è la cartella con il clone (`_src/<nome>`); `da` è l'ultimo commit documentato (può essere `null` per un sottoprogetto nuovo), `a` il commit rilasciato.
- `doc-sync/sottoprogetti.json`: per ogni sottoprogetto, le fonti di verità e le sezioni consolidate che di solito tocca.
- `doc-sync/stato.json`: ultimo commit documentato per sottoprogetto.
- Riferimenti di questa skill: [classificazione](references/classificazione.md), [mappa delle sezioni](references/mappa-sezioni.md), [formato dello storico](references/storico.md).

## Procedura (modalità «rilascio»)

Per **ogni** sottoprogetto in `lavoro.json`, nell'ordine:

### 1. Raccogli il delta

Usa solo comandi git di lettura sul clone (`S` = `sorgente`, `DA..A` = intervallo):

```bash
git -C S log --no-merges --date=short --format='%h %ad %s' DA..A     # elenco dei commit
git -C S diff --stat DA..A                                            # file toccati
git -C S diff DA..A -- <fonte di verità>                               # es. directives/versioni.md
git -C S show A:<file>                                                 # stato attuale di un file
```

Parti dalle **fonti di verità** di `sottoprogetti.json` (per `dentalcare-core`: il diff di `directives/versioni.md` è il riassunto ufficiale del rilascio; `directives/proposte-modifiche.md` dice cosa è stato deciso). Scendi nei file di codice solo per capire un cambiamento architetturale (nuovo servizio, nuova API, cambio del modello dati, della sicurezza o del rilascio). Se `DA` è `null`, documenta lo stato attuale (`A`) senza storico dei commit.

Se l'intervallo ha troppi commit per leggerli tutti, raggruppa per proposta `#NN` o per area (cartella) e leggi i dettagli solo dove serve.

### 2. Classifica

Assegna ogni modifica a una o più classi, con i criteri di [classificazione](references/classificazione.md): **architetturale**, **funzionale**, **applicativa**, **compliance**, oppure **nessun impatto sulla documentazione** (refactoring interno, test, formattazione). Annota per ognuna la proposta `#NN` e la versione, se ci sono.

### 3. Aggiorna la scheda del sottoprogetto

`docs/07-Sottoprogetti/<nome>/README.md` è lo stato dell'arte del sottoprogetto: versione in collaudo, scopo, architettura, funzioni, integrazioni, documenti collegati. Aggiorna i campi toccati e la riga «Ultimo allineamento» (data, versione, commit corto). Se la scheda non esiste, creala con la struttura delle altre.

### 4. Aggiorna le sezioni consolidate

Con la [mappa delle sezioni](references/mappa-sezioni.md) trova i documenti consolidati toccati da ogni classe di modifica e aggiornali: Architecture Handbook per le modifiche architetturali, Roadmap/Release e Progetti per quelle funzionali (stato delle proposte), Compliance per le decisioni con effetto sulla privacy. Aggiorna anche gli indici (README del repo, `Architecture-Handbook.md`, `Progetti/README.md`) se aggiungi o rinomini un documento.

**Compliance.** Il registro delle dichiarazioni DPIA (voci D-xx), le domande per il DPO e l'addendum DPIA di CLIPS sono **privati** dal 30/12/2026 per decisione del committente: stanno in `compliance/` del repo `fpapale/dentalcare`. **Non ricrearli, copiarli né riassumerli qui**, nemmeno se il delta di `dentalcare-core` li tocca: né nei documenti, né nello storico, né nel riepilogo della PR. Si cita al massimo il numero della voce («D-91»), senza il rischio. Se una modifica cambia trattamenti di dati personali o flussi AI e in quel registro manca la voce, **non inventarla**: scrivi nel riepilogo solo «serve una voce D-xx per la #NN».

### 5. Manuale utente (solo `dentalcare-core`)

Se il delta tocca `backend/src/main/resources/academy/` o `frontend/public/academy/`, rigenera il manuale:

```bash
python3 tools/genera_manuale.py S
```

Non correggere a mano i file generati. Se lo script fallisce, scrivilo nel riepilogo e vai avanti.

### 6. Storico

Aggiungi una voce per il rilascio, con il formato di [storico](references/storico.md):

- in `docs/07-Sottoprogetti/<nome>/storico/AAAA-MM.md` (mese di `oggi`): voce dettagliata del sottoprogetto;
- in `docs/08-Storico/AAAA-MM.md`: voce breve nel consolidato del mese, sotto il sottoprogetto.

Crea i file del mese se mancano, con l'intestazione del formato. Le voci vanno in ordine cronologico, **l'ultima in testa** (come `versioni.md`). Non toccare la sezione «Sintesi del mese»: la scrive la chiusura del mese.

### 7. Stato documentato

In `doc-sync/stato.json` imposta per il sottoprogetto `commit` = `A` (completo), `versione`, `documentato_il` = `oggi`, `nota` breve. Fallo **solo** se i passi 3–6 sono andati a buon fine: se ti fermi a metà, lascia lo stato com'era e spiegalo nel riepilogo.

## Dopo tutti i sottoprogetti

### 8. Coerenza del consolidato

Rileggi le parti consolidate che descrivono il prodotto nel suo insieme e controlla che non contraddicano i rilasci appena documentati: README (indice e riquadro CLIPS), `docs/03-Product-Roadmap/Product-Roadmap.md`, `docs/04-Architecture-Handbook/01-Overview.md`. Correggi solo le contraddizioni evidenti (versione, stato di una funzione, nome di un componente). Executive Summary e Vision sono nel perimetro di `01`: segnala, non modificare.

### 9. Riepilogo per la PR

Scrivi `.doc-sync-run/riepilogo.md` (in uso locale: mostralo in chat). È il corpo della PR, quindi è **pubblico**: stesse regole del passo «Prima di tutto». Struttura:

```markdown
## Rilasci documentati
| Sottoprogetto | Versione | Commit | Commit nel delta |
|---|---|---|---|

## Modifiche alla documentazione
- **architetturali:** … (file)
- **funzionali:** …
- **applicative:** …
- **compliance:** …

## Da decidere o verificare
- (voci D-xx da scrivere, testi di 01/02 da rivedere, dubbi di interpretazione, passi non riusciti)
```

Sii esplicito sui dubbi: chi rivede la PR deve sapere dove guardare.

## Modalità «chiusura-mese»

La lancia il workflow il primo giorno del mese (`mese` = mese appena chiuso). Se `lavoro.json` ha anche sottoprogetti con un delta, esegui prima la procedura «rilascio».

1. Per ogni sottoprogetto con un file `docs/07-Sottoprogetti/<nome>/storico/<mese>.md`, scrivi la sezione **«Sintesi del mese»** in testa al file: 5–10 righe su cosa è cambiato nel mese (versioni, funzioni, architettura, compliance) e cosa resta aperto.
2. In `docs/08-Storico/<mese>.md` scrivi la **«Sintesi del mese»** consolidata: una sintesi esecutiva per chi deve presentare il prodotto (cosa c'è di nuovo, perché conta, numeri: rilasci, proposte chiuse), poi una riga per sottoprogetto con il link al suo storico.
3. Aggiorna l'indice `docs/08-Storico/README.md` (riga del mese, ultima in testa) e quello di ogni sottoprogetto.
4. Se nel mese non ci sono state voci, crea comunque il file consolidato con «Nessun rilascio documentato nel mese».
5. Riepilogo per la PR come al passo 9, con titolo «Chiusura di <mese>».

## Uso locale

Se `.doc-sync-run/lavoro.json` non esiste:

1. Per ogni sottoprogetto di `sottoprogetti.json`, cerca il clone a fianco del repo: la cartella con il nome del repo (`../dentalcare` per `fpapale/dentalcare`), poi `_src/<nome>`. Se non c'è, salta il sottoprogetto e dillo.
2. `da` = `commit` di `stato.json`; `a` = `git -C <clone> rev-parse origin/<ramo>` (fai prima `git -C <clone> fetch origin <ramo>`; è una lettura). Se coincidono, il sottoprogetto è già allineato.
3. Prosegui con la procedura, poi mostra il riepilogo. Commit, push e PR li fa la persona, o li chiede esplicitamente.

## Cosa non fare

- Non fare commit, push, PR, né chiamate a GitHub.
- Non leggere `.env*`, `config/` segreti o file di credenziali dei sottoprogetti.
- Non scrivere nulla in `_src/` né nei repo dei sottoprogetti.
- Non toccare `graphify-out/`: il grafo lo rigenera il workflow dopo di te.
- Non cambiare `doc-sync/sottoprogetti.json`, i workflow o questa skill.
