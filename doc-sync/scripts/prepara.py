"""
Prepara il lavoro di doc-sync: confronta l'ultimo commit documentato di ogni sottoprogetto (doc-sync/stato.json)
con l'ultimo commit del suo ramo di rilascio, clona in _src/<nome> quelli con un delta e scrive
.doc-sync-run/lavoro.json per la skill.

Variabili d'ambiente:
  SYNC_TOKEN     token in sola lettura sui repo dei sottoprogetti (obbligatorio)
  MODALITA       rilascio | chiusura-mese (predefinita: rilascio)
  SOTTOPROGETTO  facoltativa: lavora solo su questo sottoprogetto
  DA_COMMIT      facoltativa, solo con SOTTOPROGETTO: riparte da questo commit invece che da stato.json
  MESE           facoltativa, per chiusura-mese: AAAA-MM (predefinito: il mese precedente)

Scrive in $GITHUB_OUTPUT: da_fare=true|false, sottoprogetti=<nomi separati da spazio>.
Il token non resta nei cloni: dopo il clone l'indirizzo del remote torna senza credenziali.
"""
import json
import os
import subprocess
import sys
import urllib.error
import urllib.request
from datetime import date, datetime, timedelta, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
CONFIG = json.loads((ROOT / 'doc-sync/sottoprogetti.json').read_text(encoding='utf-8'))['sottoprogetti']
STATO = json.loads((ROOT / 'doc-sync/stato.json').read_text(encoding='utf-8'))
RUN = ROOT / '.doc-sync-run'
SRC = ROOT / '_src'

TOKEN = os.environ.get('SYNC_TOKEN', '').strip()
MODALITA = os.environ.get('MODALITA', '').strip() or 'rilascio'
SOLO = os.environ.get('SOTTOPROGETTO', '').strip()
DA_FORZATO = os.environ.get('DA_COMMIT', '').strip()
OGGI = date.today()


def api(path):
    req = urllib.request.Request(f'https://api.github.com/{path}', headers={
        'Authorization': f'Bearer {TOKEN}',
        'Accept': 'application/vnd.github+json',
        'X-GitHub-Api-Version': '2022-11-28',
    })
    with urllib.request.urlopen(req, timeout=60) as r:
        return json.load(r)


def git(*args, cwd=None):
    subprocess.run(['git', *args], cwd=cwd, check=True, stdout=subprocess.DEVNULL)


def output(key, value):
    out = os.environ.get('GITHUB_OUTPUT')
    if out:
        with open(out, 'a', encoding='utf-8') as f:
            f.write(f'{key}={value}\n')


def mese_precedente():
    primo = OGGI.replace(day=1)
    return (primo - timedelta(days=1)).strftime('%Y-%m')


def main():
    if not TOKEN:
        sys.exit('Manca il secret DOCS_SYNC_TOKEN: vedi doc-sync/README.md.')
    if SOLO and SOLO not in CONFIG:
        sys.exit(f'Sottoprogetto sconosciuto: {SOLO}. Quelli configurati: {", ".join(CONFIG)}.')
    if MODALITA not in ('rilascio', 'chiusura-mese'):
        sys.exit(f'Modalità sconosciuta: {MODALITA}.')

    RUN.mkdir(exist_ok=True)
    SRC.mkdir(exist_ok=True)
    lavoro = []
    for nome, cfg in CONFIG.items():
        if SOLO and nome != SOLO:
            continue
        repo, ramo = cfg['repo'], cfg['ramo']
        try:
            testa = api(f'repos/{repo}/commits/{ramo}')
        except urllib.error.HTTPError as e:
            # Un repo che il token non vede ancora non deve fermare tutti gli altri.
            if SOLO or e.code not in (403, 404):
                raise
            print(f'::warning::{nome}: il token non legge il repo ({e.code}), sottoprogetto saltato. '
                  'Aggiungilo a DOCS_SYNC_TOKEN (doc-sync/README.md).')
            continue
        a = testa['sha']
        da = (DA_FORZATO if SOLO else '') or (STATO.get(nome) or {}).get('commit')
        if da == a:
            print(f'{nome}: già allineato a {a[:7]}.')
            continue

        # Profondità del clone: dalla data dell'ultimo commit documentato, con un giorno di margine.
        dest = SRC / nome
        if dest.exists():
            subprocess.run(['rm', '-rf', str(dest)], check=True)
        url = f'https://x-access-token:{TOKEN}@github.com/{repo}.git'
        clone = ['clone', '--quiet', '--single-branch', '--branch', ramo]
        if da:
            try:
                quando = api(f'repos/{repo}/commits/{da}')['commit']['committer']['date']
                dal = datetime.fromisoformat(quando.replace('Z', '+00:00')) - timedelta(days=1)
                clone += [f'--shallow-since={dal.astimezone(timezone.utc).strftime("%Y-%m-%d")}']
            except Exception:  # commit sconosciuto: si clona tutto e la skill lo segnalerà
                da = None
        else:
            clone += ['--depth', '1']
        git(*clone, url, str(dest))
        git('remote', 'set-url', 'origin', f'https://github.com/{repo}.git', cwd=dest)
        git('checkout', '--quiet', a, cwd=dest)
        if da:
            ok = subprocess.run(['git', 'cat-file', '-e', f'{da}^{{commit}}'], cwd=dest).returncode == 0
            if not ok:
                git('fetch', '--quiet', '--deepen=500', url, ramo, cwd=dest)
                ok = subprocess.run(['git', 'cat-file', '-e', f'{da}^{{commit}}'], cwd=dest).returncode == 0
            if not ok:
                print(f'{nome}: il commit documentato {da[:7]} non è nella storia del ramo; si documenta lo stato attuale.')
                da = None
        conta = None
        if da:
            conta = int(subprocess.run(['git', 'rev-list', '--count', '--no-merges', f'{da}..{a}'], cwd=dest,
                                       check=True, capture_output=True, text=True).stdout.strip())
        print(f'{nome}: da {da[:7] if da else "(nessuno)"} a {a[:7]}, {conta if conta is not None else "?"} commit.')
        lavoro.append({'nome': nome, 'repo': repo, 'ramo': ramo, 'sorgente': f'_src/{nome}',
                       'da': da, 'a': a, 'commit': conta})

    dati = {
        'modalita': MODALITA,
        'mese': (os.environ.get('MESE', '').strip() or mese_precedente()) if MODALITA == 'chiusura-mese'
        else OGGI.strftime('%Y-%m'),
        'oggi': OGGI.isoformat(),
        'sottoprogetti': lavoro,
    }
    (RUN / 'lavoro.json').write_text(json.dumps(dati, indent=2, ensure_ascii=False) + '\n', encoding='utf-8')
    da_fare = bool(lavoro) or MODALITA == 'chiusura-mese'
    output('da_fare', 'true' if da_fare else 'false')
    output('sottoprogetti', ' '.join(x['nome'] for x in lavoro))
    if not da_fare:
        print('Niente da documentare.')


if __name__ == '__main__':
    main()
