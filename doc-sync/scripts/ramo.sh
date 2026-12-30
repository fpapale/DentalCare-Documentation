#!/usr/bin/env bash
# Si mette sul ramo della PR automatica. Se c'è già una PR aperta di doc-sync si riparte dal suo ramo, così i
# rilasci si accumulano nella stessa PR (e stato.json resta coerente); altrimenti si riparte da main.
# Richiede GH_TOKEN (GITHUB_TOKEN del workflow) e RAMO_PR.
set -euo pipefail
cd "$(dirname "$0")/../.."
git config user.name "github-actions[bot]"
git config user.email "41898282+github-actions[bot]@users.noreply.github.com"

aperta=$(gh api "repos/${GITHUB_REPOSITORY}/pulls?state=open&head=${GITHUB_REPOSITORY_OWNER}:${RAMO_PR}" --jq 'length')
if [ "$aperta" != "0" ] && git ls-remote --exit-code --heads origin "$RAMO_PR" >/dev/null 2>&1; then
  git fetch --quiet origin "$RAMO_PR"
  git checkout --quiet -B "$RAMO_PR" FETCH_HEAD
  # Si porta dentro main, se è andato avanti nel frattempo.
  if ! git merge --quiet --no-edit origin/main; then
    # Il manuale è generato dalle lezioni: se il conflitto è solo lì si prende tutta la cartella di main, così testi e
    # immagini restano della stessa versione. Ogni altro conflitto va risolto da una persona.
    manuale=docs/05-Manuale-Utente
    altri=$(git diff --name-only --diff-filter=U -- . ":(exclude)$manuale")
    if [ -n "$altri" ] || [ -z "$(git diff --name-only --diff-filter=U)" ]; then
      echo "::error::Conflitto tra la PR aperta e main: risolvilo a mano e rilancia."
      printf '%s\n' "$altri"
      exit 1
    fi
    git rm -rfq --ignore-unmatch -- "$manuale"
    git checkout --quiet origin/main -- "$manuale"
    git commit --quiet --no-edit
    echo "::warning::Conflitto nel manuale generato: tenuta la versione di main."
  fi
  echo "Continuo la PR aperta sul ramo $RAMO_PR."
else
  git checkout --quiet -B "$RAMO_PR" origin/main
  echo "Nuovo ramo $RAMO_PR da main."
fi
