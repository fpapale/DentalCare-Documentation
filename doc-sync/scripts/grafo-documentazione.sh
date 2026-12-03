#!/usr/bin/env bash
# Aggiorna il grafo Graphify della documentazione (graphify-out/ di questo repo, pubblico).
# Estrazione incrementale: rilegge col modello solo i documenti cambiati (cache semantica in graphify-out/cache).
# Richiede ANTHROPIC_API_KEY. Facoltativa GRAPHIFY_MODEL per scegliere il modello.
set -euo pipefail
cd "$(dirname "$0")/../.."

prima=$(find graphify-out -mindepth 1 -maxdepth 1 -type d -name '20??-??-??' | sort)
modello=()
[ -n "${GRAPHIFY_MODEL:-}" ] && modello=(--model "$GRAPHIFY_MODEL")

# --allow-partial: un documento riscritto può avere meno nodi di prima (è normale in un wiki che cambia). Graphify
# non segna come fatti i file sospetti, quindi li rilegge al giro successivo.
if graphify extract . --backend claude --allow-partial "${modello[@]}" >.doc-sync-run/graphify-documentazione.log 2>&1; then
  tail -n 5 .doc-sync-run/graphify-documentazione.log
else
  echo "Grafo della documentazione non aggiornato: resta quello precedente. Ultime righe del log:"
  tail -n 15 .doc-sync-run/graphify-documentazione.log
  # Si torna al grafo precedente ma si tiene la cache semantica appena pagata: il prossimo giro non rilegge tutto.
  git checkout -- graphify-out ':(exclude)graphify-out/cache' 2>/dev/null || true
  git clean -fdq graphify-out -e cache 2>/dev/null || true
  exit 0
fi

# Graphify salva una copia datata del grafo precedente a ogni giro: la storia di git la rende inutile.
dopo=$(find graphify-out -mindepth 1 -maxdepth 1 -type d -name '20??-??-??' | sort)
comm -13 <(printf '%s\n' "$prima") <(printf '%s\n' "$dopo") | while read -r d; do [ -n "$d" ] && rm -rf "$d"; done
