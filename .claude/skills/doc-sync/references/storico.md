# Formato dello storico

Due livelli, un file per mese. L'ultima voce sta **in testa**, sotto la sintesi.

## Sottoprogetto: `docs/07-Sottoprogetti/<nome>/storico/AAAA-MM.md`

```markdown
# <nome> — <mese in lettere> <anno>

[Scheda del sottoprogetto](../README.md) · [Storico consolidato del mese](../../../08-Storico/AAAA-MM.md)

## Sintesi del mese

_Si scrive alla chiusura del mese._

## Rilasci

### <versione o «senza versione»> — GG/MM/AAAA · `<commit corto>`

<N> commit, da `<da corto>` a `<a corto>`.

- **Architetturali:** … (#NN)
- **Funzionali:** … (#NN)
- **Applicative:** …
- **Compliance:** …

Documenti aggiornati: [titolo](percorso relativo), …
```

Ometti le righe delle classi senza modifiche. Se il rilascio non ha impatto sulla documentazione, scrivi una riga sola: «Nessuna modifica con impatto sulla documentazione (refactoring, test).»

## Consolidato: `docs/08-Storico/AAAA-MM.md`

```markdown
# Storico di <mese in lettere> <anno>

## Sintesi del mese

_Si scrive alla chiusura del mese._

## Rilasci

### GG/MM/AAAA — <nome> <versione>

- 1–3 righe sulle modifiche che contano per il prodotto, con le proposte (#NN).
- [Dettaglio](../07-Sottoprogetti/<nome>/storico/AAAA-MM.md)
```

## Indici

- `docs/08-Storico/README.md`: tabella dei mesi (ultimo in testa) con il numero di rilasci e i sottoprogetti coinvolti.
- `docs/07-Sottoprogetti/<nome>/README.md`, § Storico: elenco dei mesi con link.
