# doc-sync: la documentazione si allinea da sola ai rilasci

A ogni rilascio in collaudo di un sottoprogetto (i repo `dentalcare-*` e `llm-ner-gateway`), la documentazione di questo repo viene aggiornata da Claude Code con la skill [`doc-sync`](../.claude/skills/doc-sync/SKILL.md) e il risultato arriva come **PR da rivedere**. Nella stessa esecuzione si aggiornano lo storico mensile e i grafi Graphify.

```
rilascio in collaudo (push su staging)            primo del mese, 05:30 UTC
  └─ workflow del sottoprogetto                      │
       └─ «Notifica alla documentazione» ───────┐    │
                                                ▼    ▼
                            DentalCare-Documentation: workflow doc-sync
                              1. ramo della PR (riprende la PR aperta, se c'è)
                              2. delta: per ogni sottoprogetto, stato.json → ultimo commit del ramo
                              3. Claude Code + skill doc-sync: schede, sezioni consolidate, manuale, storico
                              4. Graphify della documentazione (in questo repo, nella PR)
                              5. controllo del repo pubblico, poi PR (o commento sulla PR aperta)
                              6. Graphify del codice e consolidato (ramo privato `graphify` di fpapale/dentalcare)
```

## Cosa produce

| Livello | Dove | Chi lo aggiorna |
|---|---|---|
| Scheda di ogni sottoprogetto (stato dell'arte) | `docs/07-Sottoprogetti/<nome>/README.md` | doc-sync a ogni rilascio |
| Storico mensile del sottoprogetto | `docs/07-Sottoprogetti/<nome>/storico/AAAA-MM.md` | una voce a ogni rilascio, la sintesi a fine mese |
| Documentazione consolidata | `docs/03`–`docs/06`, README | doc-sync, solo le sezioni toccate; `05` rigenerato dall'Academy; `01`–`02` mai (solo segnalazioni) |
| Storico mensile consolidato | `docs/08-Storico/AAAA-MM.md` | una voce a ogni rilascio, sintesi esecutiva a fine mese |
| Stato documentato | `doc-sync/stato.json` | ultimo commit documentato per sottoprogetto |
| Grafo della documentazione | `graphify-out/` (pubblico) | estrazione incrementale col modello, nella PR |
| Grafi del codice e consolidato | ramo `graphify` di `fpapale/dentalcare` (privato) | `graphify update` (AST, senza costi di modello) e unione |

I grafi del codice non entrano mai in questo repo: è pubblico, il codice no.

## Scelte

- **Delta, non riscrittura.** Ogni giro parte dall'ultimo commit documentato (`stato.json`) e tocca solo le sezioni coinvolte. Il commit documentato avanza solo col merge della PR.
- **Ogni giro recupera tutto.** Il segnale di un sottoprogetto fa documentare *tutti* i sottoprogetti con un delta: se un evento si perde (due rilasci insieme), lo recupera il giro dopo, o la chiusura del mese.
- **Una PR alla volta.** Finché la PR `doc-sync/automatico` è aperta, i nuovi rilasci si aggiungono a quella (un commit e un commento per rilascio). Dopo il merge, il rilascio successivo apre una PR nuova.
- **Repo pubblico.** Il modello lavora senza credenziali di push; il suo output e quello di Graphify sul codice non vanno nel log; prima della PR un controllo blocca IP privati, segreti e file dei sorgenti.

## Impostazione una tantum

### 1. Token `DOCS_SYNC_TOKEN`

Un *fine-grained personal access token* di `fpapale` ([crealo qui](https://github.com/settings/personal-access-tokens/new)), scadenza a scelta (va rinnovato alla scadenza):

- **Repository access:** `DentalCare-Documentation`, `dentalcare`, `dentalcare-clinical-knowledge`, `dentalcare-gaia-chairside`, `dentalcare-theme`, `llm-ner-gateway`, `dentalcare-skedul-ai`, `dentalcare-oraint`, `dentalcare-lab` (e ogni nuovo `dentalcare-*`).
- **Permissions → Contents: Read and write.** Serve la scrittura su `DentalCare-Documentation` (per ricevere il segnale `repository_dispatch`) e su `dentalcare` (ramo `graphify`); sugli altri basterebbe la lettura, ma un token fine-grained ha un solo livello per tutti i repo scelti. Per evitare che il token possa scrivere direttamente su `main` di questo repo, proteggi `main` (punto 4).

Salvalo come secret **`DOCS_SYNC_TOKEN`** (Settings → Secrets and variables → Actions) in **tutti** questi repo: qui lo usa doc-sync per leggere i sorgenti e scrivere i grafi, nei sottoprogetti lo usa il passo di notifica.

### 2. Abbonamento Claude (`CLAUDE_CODE_OAUTH_TOKEN`) e chiave API

Claude Code (la skill) usa l'**abbonamento Claude** di chi genera il token, senza costi a consumo:

1. Sul PC, con Claude Code installato: `claude setup-token`. Si apre il browser per l'accesso all'account Claude; alla fine il terminale mostra un token che inizia con `sk-ant-oat01-` e vale un anno.
2. Salvalo come secret **`CLAUDE_CODE_OAUTH_TOKEN`** in questo repo.

Il secret **`ANTHROPIC_API_KEY`** (chiave a consumo) resta facoltativo e serve a due cose: è la riserva di Claude Code se il token manca, e lo usa Graphify per il grafo della documentazione (Graphify chiama l'API direttamente; senza la chiave il grafo non si aggiorna e il workflow lo segnala con un avviso). Facoltative, come *variables* del repo: `DOC_SYNC_MODEL` (modello di Claude Code, altrimenti quello predefinito) e `GRAPHIFY_MODEL`.

Se Claude non riesce a lavorare (token scaduto, credito finito, limite dell'abbonamento) il workflow **fallisce** con il motivo nel log e GitHub ti avvisa per email; non aggiunge commit vuoti alla PR. Il giro successivo recupera tutto.

### 3. Permesso di aprire PR

In questo repo: Settings → Actions → General → Workflow permissions → spunta **«Allow GitHub Actions to create and approve pull requests»**.

### 4. Consigliato: proteggere `main`

Settings → Branches → regola su `main` con «Require a pull request before merging». Così nemmeno un errore può scrivere direttamente sulla documentazione ufficiale.

### 5. Notifica dai sottoprogetti

Nel workflow di rilascio in collaudo di ogni sottoprogetto c'è un job **«Notifica alla documentazione»** che, a rilascio riuscito, invia l'evento `rilascio-collaudo` a questo repo. Le PR che lo aggiungono:

| Sottoprogetto | Workflow | Quando avvisa |
|---|---|---|
| `fpapale/dentalcare` (dentalcare-core) | `deploy-coll.yml` | dopo «Deploy Collaudo (COLL)» riuscito, solo dal ramo `staging` |
| `fpapale/dentalcare-clinical-knowledge` | `deploy-coll.yml` | dopo «Deploy Collaudo CKM (COLL)» riuscito, solo da `staging` |
| `fpapale/dentalcare-gaia-chairside` | `notifica-documentazione.yml` (nuovo) | a ogni push su `main` |
| `fpapale/dentalcare-theme` | `notifica-documentazione.yml` (nuovo) | a ogni push su `main` |
| `fpapale/llm-ner-gateway` | `notifica-documentazione.yml` (nuovo) | a ogni push su `main` |
| `fpapale/dentalcare-skedul-ai` | `notifica-documentazione.yml` (nuovo) | a ogni push su `staging` (in fase 1 non c'è ancora un deploy in collaudo) |
| `fpapale/dentalcare-oraint` | `notifica-documentazione.yml` (nuovo) | a ogni push su `staging` (oggi si pubblica solo in sviluppo) |
| `fpapale/dentalcare-lab` | `notifica-documentazione.yml` (nuovo) | a ogni push su `main`, tranne i messaggi in `allineamento/` |

Senza il secret il job scrive un avviso e non fa fallire il rilascio.

## Uso

- **Automatico:** non serve fare nulla; rivedi e fai il merge della PR «Documentazione: allineamento automatico…».
- **A mano da GitHub:** Actions → «Allineamento documentazione (doc-sync)» → *Run workflow*. Con `sottoprogetto` e `da_commit` puoi riallineare un sottoprogetto da un punto preciso (per esempio per recuperare rilasci precedenti all'avvio). Con `chiusura-mese` e `mese` rigeneri la sintesi di un mese.
- **A mano in locale:** da Claude Code nella cartella del repo, con i sottoprogetti clonati a fianco, chiedi «/doc-sync» o «allinea la documentazione». La skill ricava il delta da `stato.json` e modifica i file; commit e PR li fai tu.

### Interrogare i grafi

- Documentazione (pubblico): `graphify query "<domanda>"` nella cartella di questo repo.
- Codice e consolidato (privati): `git -C D:\dentalcare fetch origin graphify` e `git -C D:\dentalcare worktree add ..\dentalcare-grafi graphify`, poi
  `graphify query "<domanda>" --graph ..\dentalcare-grafi\consolidato\graphify-out\graph.json`.
  I grafi oltre 45 MB sono pubblicati compressi, perché GitHub rifiuta i file oltre 100 MB: se trovi `graph.json.gz`, prima decomprimilo (`gunzip -k`, o 7-Zip su Windows).
  Il consolidato unisce il codice di tutti i sottoprogetti e la documentazione: è il punto di partenza per domande trasversali e per preparare presentazioni, slide e video sul prodotto.

## Aggiungere un sottoprogetto

1. Una voce in [`sottoprogetti.json`](sottoprogetti.json) (repo, ramo di rilascio, fonti di verità, sezioni consolidate). Se il progetto non è pubblico nei dettagli, aggiungi il campo `riservato` con ciò che si può scrivere.
2. Una voce in [`stato.json`](stato.json) con il commit da cui partire (o `null` per documentare lo stato attuale da zero).
3. Il repo nel token `DOCS_SYNC_TOKEN` e il secret nel nuovo repo. Finché il token non lo comprende, doc-sync salta quel sottoprogetto con un avviso e lavora sugli altri.
4. Il job «Notifica alla documentazione» nel suo workflow di rilascio (copia quello di `dentalcare-theme` e cambia ramo e nome).
5. Una riga nella tabella di `docs/07-Sottoprogetti/README.md` (la scheda la crea doc-sync al primo giro).

## File

| File | Cosa fa |
|---|---|
| `.github/workflows/doc-sync.yml` | il workflow |
| `.claude/skills/doc-sync/` | la skill e i suoi riferimenti (classificazione, mappa delle sezioni, formato dello storico) |
| `doc-sync/scripts/ramo.sh` | ramo della PR, ripresa della PR aperta |
| `doc-sync/scripts/prepara.py` | delta dei sottoprogetti, cloni in `_src/` (ignorati da git) |
| `doc-sync/scripts/grafo-documentazione.sh` | grafo della documentazione |
| `doc-sync/scripts/grafo-codice.sh` | grafi del codice e consolidato, nel ramo privato |
| `doc-sync/scripts/controllo-pubblico.sh` | blocca IP privati, segreti e sorgenti prima della PR |
| `doc-sync/scripts/apri-pr.sh` | commit, push e PR |
