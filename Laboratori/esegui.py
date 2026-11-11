#!/usr/bin/env python3
"""Esegue gli esempi del corso con percorsi e dipendenze interne già predisposti."""
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
import argparse
import json
import os
import shutil
import subprocess
import sys
import time

HERE = Path(__file__).resolve().parent
CATALOG = json.loads((HERE.parent / 'LaTeX/catalogo.json').read_text(encoding='utf-8'))


def run_one(script, kind, rscript, timeout):
    language = 'Python' if script.suffix == '.py' else 'R'
    root = HERE / language
    log_dir = root / 'risultati' / '_esecuzione'
    log_dir.mkdir(parents=True, exist_ok=True)
    label = '-'.join(script.relative_to(root).with_suffix('').parts)
    start = time.monotonic()
    env = os.environ.copy()
    env['MPLBACKEND'] = 'Agg'
    env.setdefault('OMP_NUM_THREADS', '1')
    if language == 'Python':
        command = [sys.executable, str(script)]
    else:
        # R legge il nome dello script dagli argomenti, senza interpolarlo in codice.
        prelude = '''args <- commandArgs(trailingOnly=TRUE)
out <- file.path("risultati", "_esecuzione", args[2])
dir.create(out, recursive=TRUE, showWarnings=FALSE)
cairo_pdf(file.path(out, "grafici.pdf"))
'''
        if kind == 'estratti' and script.parent.parent.name == 'M05':
            prelude += 'source("M05/Supporto/calcoli.R", encoding="UTF-8")\n'
            if script.stem == 'ggplot':
                prelude += 'source("M05/Supporto/figure.R", encoding="UTF-8")\n'
        prelude += 'source(args[1], encoding="UTF-8")\nwhile(dev.cur() > 1) dev.off()\n'
        command = [rscript, '--vanilla', '-e', prelude, str(script), label]
    try:
        result = subprocess.run(command, cwd=root, env=env, capture_output=True,
                                text=True, encoding='utf-8', errors='replace', timeout=timeout)
        code = result.returncode
        output = result.stdout + result.stderr
    except subprocess.TimeoutExpired:
        code, output = 124, 'Tempo massimo di esecuzione superato.\n'
    (log_dir / (label + '.txt')).write_text(output, encoding='utf-8')
    record = {'script': str(script.relative_to(HERE)), 'codice_uscita': code,
              'secondi': round(time.monotonic() - start, 2)}
    (log_dir / (label + '.json')).write_text(json.dumps(record, indent=2) + '\n')
    print(('OK   ' if code == 0 else 'ERRORE ') + record['script'], flush=True)
    if code:
        print(output[-1800:], flush=True)
    return code == 0


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('attivita', choices=['figure', 'esercizi', 'estratti', 'python', 'tutto'])
    parser.add_argument('moduli', nargs='*', help='Moduli, per esempio M01 M05; omettere per tutti')
    parser.add_argument('--rscript', default='Rscript')
    parser.add_argument('--jobs', type=int, default=2)
    parser.add_argument('--timeout', type=int, default=600, help='Secondi massimi per singolo script')
    args = parser.parse_args()
    modules = {x.upper() for x in args.moduli} or {x['id'] for x in CATALOG}
    unknown = modules - {x['id'] for x in CATALOG}
    if unknown:
        parser.error('Moduli sconosciuti: ' + ', '.join(sorted(unknown)))
    if args.jobs < 1 or args.timeout < 1:
        parser.error('--jobs e --timeout devono essere positivi')
    rscript = shutil.which(args.rscript)
    if args.attivita != 'python' and not rscript:
        parser.error('Rscript assente: installare R oppure specificare --rscript.')
    phases = ['figure', 'esercizi', 'estratti', 'python'] if args.attivita == 'tutto' else [args.attivita]
    # Gli estratti di alcuni moduli leggono risultati prodotti da Figure.R.
    if args.attivita == 'estratti':
        phases.insert(0, 'figure')
    total = 0
    for phase in phases:
        scripts = []
        for module in sorted(modules):
            if phase == 'figure':
                scripts += [HERE / 'R' / module / 'Figure.R']
            elif phase == 'python':
                scripts += sorted((HERE / 'Python' / module).glob('*.py'))
            else:
                subfolder = 'Esercizi' if phase == 'esercizi' else 'Estratti'
                scripts += sorted((HERE / 'R' / module / subfolder).glob('*.R'))
        with ThreadPoolExecutor(max_workers=args.jobs) as pool:
            outcomes = list(pool.map(lambda p: run_one(p, phase, rscript, args.timeout), scripts))
        total += len(scripts)
        if not all(outcomes):
            parser.exit(1, 'Consultare i log in Laboratori/R/risultati/_esecuzione o Laboratori/Python/risultati/_esecuzione.\n')
    if total == 0:
        parser.error('Nessuna attività del tipo richiesto nei moduli selezionati.')
    print('Esecuzioni completate: ' + str(total))


if __name__ == '__main__':
    main()
