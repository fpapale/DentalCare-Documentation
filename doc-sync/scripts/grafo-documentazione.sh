#!/usr/bin/env bash
# Aggiorna il grafo Graphify della documentazione (graphify-out/ di questo repo, pubblico).
# Estrazione incrementale: rilegge col modello solo i documenti cambiati (cache semantica in graphify-out/cache).
# Richiede ANTHROPIC_API_KEY. Facoltativa GRAPHIFY_MODEL per scegliere il modello.
set -euo pipefail
cd "$(dirname "$0")/../.."

prima=$(find graphify-out -mindepth 1 -maxdepth 1 -type d -name '20??-??-??' | sort)
modello=()
[ -n "${GRAPHIFY_MODEL:-}" ] && modello=(--model "$GRAPHIFY_MODEL")

if graphify extract . --backend claude "${modello[@]}" >.doc-sync-run/graphify-documentazione.log 2>&1; then
  tail -n 5 .doc-sync-run/graphify-documentazione.log
else
  echo "Grafo della documentazione non aggiornato: resta quello precedente. Ultime righe del log:"
  tail -n 15 .doc-sync-run/graphify-documentazione.log
  git checkout -- graphify-out 2>/dev/null || true
  git clean -fdq graphify-out 2>/dev/null || true
  exit 0
fi

# Graphify salva una copia datata del grafo precedente a ogni giro: la storia di git la rende inutile.
dopo=$(find graphify-out -mindepth 1 -maxdepth 1 -type d -name '20??-??-??' | sort)
comm -13 <(printf '%s\n' "$prima") <(printf '%s\n' "$dopo") | while read -r d; do [ -n "$d" ] && rm -rf "$d"; done
