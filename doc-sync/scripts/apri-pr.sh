#!/usr/bin/env bash
# Fa il commit delle modifiche di doc-sync, le spinge sul ramo della PR e apre la PR (o la aggiorna con un commento).
# Richiede GH_TOKEN (GITHUB_TOKEN del workflow), RAMO_PR, MODALITA, SOTTOPROGETTI.
set -euo pipefail
cd "$(dirname "$0")/../.."

git config user.name "github-actions[bot]"
git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
git add -A
if git diff --cached --quiet; then
  echo "Nessuna modifica: niente PR."
  exit 0
fi
bash doc-sync/scripts/controllo-pubblico.sh

oggi=$(date -u +%d/%m/%Y)
if [ "$MODALITA" = "chiusura-mese" ]; then
  messaggio="docs(storico): chiusura del mese ${MESE_CHIUSO:-} (doc-sync)"
else
  messaggio="docs(doc-sync): allineamento ai rilasci in collaudo di ${SOTTOPROGETTI:-tutti i sottoprogetti} (${oggi})"
fi
git commit --quiet -m "$messaggio"
git push --quiet "https://x-access-token:${GH_TOKEN}@github.com/${GITHUB_REPOSITORY}.git" "HEAD:refs/heads/${RAMO_PR}"

riepilogo=.doc-sync-run/riepilogo.md
[ -s "$riepilogo" ] || printf 'La skill non ha scritto il riepilogo: controlla le modifiche file per file.\n' > "$riepilogo"
corpo=.doc-sync-run/corpo-pr.md
{
  echo "Aggiornamento automatico della documentazione (skill \`doc-sync\`), dal workflow [${GITHUB_WORKFLOW}](${GITHUB_SERVER_URL}/${GITHUB_REPOSITORY}/actions/runs/${GITHUB_RUN_ID})."
  echo
  cat "$riepilogo"
  echo
  echo "---"
  echo "Prima del merge: controlla che i testi siano corretti e che non ci siano dettagli riservati (il repo è pubblico). Con il merge, \`doc-sync/stato.json\` segna questi commit come documentati."
} > "$corpo"

numero=$(gh api "repos/${GITHUB_REPOSITORY}/pulls?state=open&head=${GITHUB_REPOSITORY_OWNER}:${RAMO_PR}" --jq '.[0].number // empty')
if [ -n "$numero" ]; then
  gh api "repos/${GITHUB_REPOSITORY}/issues/${numero}/comments" -F body=@"$corpo" >/dev/null
  echo "PR #${numero} aggiornata."
else
  titolo="Documentazione: allineamento automatico ai rilasci in collaudo"
  [ "$MODALITA" = "chiusura-mese" ] && titolo="Documentazione: chiusura del mese ${MESE_CHIUSO:-}"
  numero=$(gh api "repos/${GITHUB_REPOSITORY}/pulls" -f title="$titolo" -f head="$RAMO_PR" -f base=main -F body=@"$corpo" --jq .number)
  gh api "repos/${GITHUB_REPOSITORY}/issues/${numero}/assignees" -f "assignees[]=${GITHUB_REPOSITORY_OWNER}" >/dev/null || true
  echo "Aperta la PR #${numero}."
fi
