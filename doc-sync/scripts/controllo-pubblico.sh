#!/usr/bin/env bash
# Controllo prima della PR: il repo è pubblico. Blocca se le righe AGGIUNTE contengono indirizzi IP privati,
# segreti riconoscibili o file dei sorgenti privati. Si lancia dopo `git add -A`.
set -euo pipefail

if git diff --cached --name-only | grep -E '^(_src/|\.doc-sync-run/)' ; then
  echo "ERRORE: nella PR finirebbero file dei sorgenti privati o di lavoro (elenco sopra)."
  exit 1
fi

# Documenti di compliance privati dal 30/12/2026: non devono tornare in questo repo.
if git diff --cached --name-only --diff-filter=d | grep -E '(^|/)(dichiarazioni-dpia|domande-per-il-dpo|Fase-4-Clinical-Intelligence-DPIA-Addendum)\.md$' ; then
  echo "ERRORE: il registro DPIA e le domande per il DPO sono privati (repo dentalcare, compliance/)."
  exit 1
fi

# Solo righe aggiunte; esclusi il grafo dei documenti (deriva dagli stessi documenti) e questi script (contengono i modelli).
aggiunte=$(git diff --cached -U0 --no-color -- . ':(exclude)graphify-out/**' ':(exclude)doc-sync/scripts/**' | grep -E '^\+[^+]' || true)

trovati=$(printf '%s\n' "$aggiunte" | grep -nE \
  -e '\b(10\.[0-9]{1,3}|192\.168|172\.(1[6-9]|2[0-9]|3[01]))\.[0-9]{1,3}\.[0-9]{1,3}\b' \
  -e '(ghp_|gho_|github_pat_|sk-ant-|sk-[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}|xox[baprs]-)' \
  -e '-----BEGIN [A-Z ]*PRIVATE KEY-----' \
  -e '(password|passwd|secret|api[_-]?key|token)[[:space:]]*[:=][[:space:]]*["'"'"']?[A-Za-z0-9/+_.-]{12,}' \
  || true)

if [ -n "$trovati" ]; then
  echo "ERRORE: le modifiche contengono dati che non possono andare in un repo pubblico."
  echo "Righe sospette (numerate nel diff, testo omesso):"
  printf '%s\n' "$trovati" | cut -d: -f1 | tr '\n' ' '
  echo
  echo "Correggi a mano o rilancia doc-sync: la PR non è stata aperta."
  exit 1
fi
echo "Controllo del repo pubblico superato."
