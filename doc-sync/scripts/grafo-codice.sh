#!/usr/bin/env bash
# Aggiorna i grafi Graphify del CODICE dei sottoprogetti appena rilasciati e il grafo consolidato
# (codice di tutti i sottoprogetti + documentazione), e li pubblica nel ramo privato indicato in
# doc-sync/sottoprogetti.json (grafo_codice). Non scrive nulla in questo repo pubblico.
#
# Uso: grafo-codice.sh "<sottoprogetto> <sottoprogetto> ..."
# Richiede: SYNC_TOKEN (scrittura sul repo del grafo), graphify sul PATH, i sorgenti in _src/<nome>.
#
# Struttura del ramo:
#   sottoprogetti/<nome>/graphify-out/   grafo del codice di ogni sottoprogetto (AST, nessun costo di modello)
#   consolidato/graphify-out/            unione di tutti i grafi dei sottoprogetti e di quello della documentazione
# I graph.json grandi si pubblicano compressi (graph.json.gz): GitHub rifiuta i file oltre 100 MB.
set -euo pipefail

ROOT=$(cd "$(dirname "$0")/../.." && pwd)
CFG="$ROOT/doc-sync/sottoprogetti.json"
REPO=$(python3 -c "import json;print(json.load(open('$CFG'))['grafo_codice']['repo'])")
RAMO=$(python3 -c "import json;print(json.load(open('$CFG'))['grafo_codice']['ramo'])")
LAVORO="$ROOT/.doc-sync-run/grafi"
URL="${GRAFO_URL:-https://x-access-token:${SYNC_TOKEN}@github.com/${REPO}.git}"  # GRAFO_URL: solo per le prove in locale

rm -rf "$LAVORO"
if git ls-remote --exit-code --heads "$URL" "$RAMO" >/dev/null 2>&1; then
  git clone --quiet --depth 1 --branch "$RAMO" "$URL" "$LAVORO"
else
  # Primo giro: ramo orfano, senza la storia del codice.
  git init --quiet "$LAVORO"
  git -C "$LAVORO" checkout --quiet --orphan "$RAMO"
  git -C "$LAVORO" remote add origin "$URL"
  cat > "$LAVORO/README.md" <<'EOF'
# Grafi Graphify del codice (privati)

Ramo generato da doc-sync (repo DentalCare-Documentation): non modificare a mano.

- `sottoprogetti/<nome>/graphify-out/`: grafo del codice di ogni sottoprogetto, aggiornato a ogni rilascio in collaudo.
- `consolidato/graphify-out/`: unione dei grafi di tutti i sottoprogetti e del grafo della documentazione.

Per interrogarli: `git worktree add ../dentalcare-grafi graphify`, poi
`graphify query "<domanda>" --graph ../dentalcare-grafi/consolidato/graphify-out/graph.json`.
Se trovi `graph.json.gz`, prima decomprimilo con `gunzip -k`.
EOF
fi

# Si lavora sempre sui grafi in chiaro; la compressione è solo nel ramo pubblicato.
find "$LAVORO" -name graph.json.gz -not -path '*/.git/*' -exec gunzip -f {} +

for nome in $1; do
  src="$ROOT/_src/$nome"
  dest="$LAVORO/sottoprogetti/$nome/graphify-out"
  [ -d "$src" ] || { echo "$nome: sorgenti assenti, salto."; continue; }
  # Si riparte dal grafo pubblicato l'ultima volta, così l'aggiornamento è incrementale.
  if [ -d "$dest" ]; then
    rm -rf "$src/graphify-out"
    cp -r "$dest" "$src/graphify-out"
  fi
  echo "$nome: aggiornamento del grafo del codice..."
  # L'output di graphify cita percorsi e nomi del codice privato: non va nel log di un repo pubblico.
  if ! (cd "$src" && graphify update . --force >"$ROOT/.doc-sync-run/graphify-$nome.log" 2>&1); then
    echo "$nome: graphify update non riuscito (log non pubblicato). Il grafo precedente resta valido."
    continue
  fi
  # Copie di sicurezza datate: la storia del ramo le rende inutili.
  find "$src/graphify-out" -mindepth 1 -maxdepth 1 -type d -regex '.*/[0-9]\{4\}-[0-9]\{2\}-[0-9]\{2\}' -exec rm -rf {} +
  rm -rf "$dest"
  mkdir -p "$(dirname "$dest")"
  cp -r "$src/graphify-out" "$dest"
  python3 -c "import json;g=json.load(open('$dest/graph.json'));print('$nome:',len(g['nodes']),'nodi,',len(g.get('links',g.get('edges',[]))),'archi')"
done

# Consolidato: i grafi dei sottoprogetti + quello della documentazione (pubblico).
grafi=()
for g in "$LAVORO"/sottoprogetti/*/graphify-out/graph.json; do [ -f "$g" ] && grafi+=("$g"); done
if [ -f "$ROOT/graphify-out/graph.json" ]; then
  mkdir -p "$ROOT/.doc-sync-run/documentazione/graphify-out"
  cp "$ROOT/graphify-out/graph.json" "$ROOT/.doc-sync-run/documentazione/graphify-out/graph.json"
  grafi+=("$ROOT/.doc-sync-run/documentazione/graphify-out/graph.json")
fi
if [ "${#grafi[@]}" -ge 2 ]; then
  rm -rf "$LAVORO/consolidato"
  mkdir -p "$LAVORO/consolidato/graphify-out"
  if graphify merge-graphs "${grafi[@]}" --out "$LAVORO/consolidato/graphify-out/graph.json" >"$ROOT/.doc-sync-run/graphify-consolidato.log" 2>&1 \
     && (cd "$LAVORO/consolidato" && graphify cluster-only . --no-viz --no-label >>"$ROOT/.doc-sync-run/graphify-consolidato.log" 2>&1); then
    python3 -c "import json;g=json.load(open('$LAVORO/consolidato/graphify-out/graph.json'));print('consolidato:',len(g['nodes']),'nodi')"
  else
    echo "Grafo consolidato non riuscito (log non pubblicato)."
  fi
fi

cd "$LAVORO"
git config user.name "github-actions[bot]"
git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
# GitHub avvisa oltre 50 MB e rifiuta oltre 100. Con -n il file compresso cambia solo se cambia il grafo.
find . -name graph.json -not -path './.git/*' -size +45M -exec gzip -n -9 -f {} +
git add -A -f .
if git diff --cached --quiet; then
  echo "Grafi del codice invariati."
  exit 0
fi
git commit --quiet -m "graphify: grafi del codice dopo il rilascio di: $1 [skip ci]"
git push --quiet origin "HEAD:$RAMO"
echo "Grafi del codice pubblicati nel ramo privato $RAMO."
