#!/usr/bin/env python3
"""Compila i sorgenti unici senza creare file ausiliari accanto alle slide."""
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
import argparse
import json
import re
import shutil
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent


def compile_one(item, engine, logs):
    source = ROOT / item['latex']
    destination = ROOT / item['pdf']
    with tempfile.TemporaryDirectory(prefix='geologia-' + item['id'] + '-') as temp:
        work = Path(temp)
        for step in (1, 2):
            command = [engine, '-no-shell-escape', '-interaction=nonstopmode',
                       '-halt-on-error', '-file-line-error',
                       '-output-directory=' + temp, str(source)]
            result = subprocess.run(command, cwd=HERE, capture_output=True,
                                    text=True, encoding='utf-8', errors='replace')
            if logs:
                (logs / (item['id'] + '-passaggio-' + str(step) + '.txt')).write_text(
                    result.stdout + result.stderr, encoding='utf-8')
            if result.returncode:
                raise RuntimeError(item['id'] + ': compilazione interrotta\n' +
                                   (result.stdout + result.stderr)[-4500:])
        log = (work / (source.stem + '.log')).read_text(errors='replace')
        problems = re.findall(r'(?:Overfull|Missing character:)[^\n]+', log)
        limits = {'TitleBox': .98, 'BodyBox': 8.14,
                  'SideBox': 7.5, 'RecallBox': 1.05}
        for match in re.finditer(r'GEOBOX:(\d+)-(\w+):([\d.]+)pt:([\d.]+)pt:([\d.]+)pt', log):
            if float(match[4]) + float(match[5]) > limits[match[2]] * 28.45274 + .01:
                problems.append('Slide ' + match[1] + ': altezza ' + match[2])
        if problems:
            raise RuntimeError(item['id'] + ': ' + '; '.join(problems))
        destination.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(work / (source.stem + '.pdf'), destination)
    print(item['id'] + ' → ' + str(destination.relative_to(ROOT)), flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('moduli', nargs='*', help='Identificativi, per esempio M01 M05 P03')
    parser.add_argument('--tutto', action='store_true', help='Tutte le presentazioni e la guida M05')
    parser.add_argument('--guida', action='store_true', help='Includi la guida dei laboratori M05')
    parser.add_argument('--jobs', type=int, default=2, help='Compilazioni simultanee (predefinito: 2)')
    parser.add_argument('--xelatex', default='xelatex', help='Percorso dell’eseguibile XeLaTeX')
    parser.add_argument('--log-dir', type=Path, help='Cartella opzionale per i log di compilazione')
    args = parser.parse_args()
    engine = shutil.which(args.xelatex)
    if not engine:
        parser.error('XeLaTeX assente: installare TeX Live o MiKTeX con i pacchetti indicati in LEGGIMI.md.')
    if args.jobs < 1:
        parser.error('--jobs deve essere almeno 1')
    catalog = json.loads((HERE / 'catalogo.json').read_text(encoding='utf-8'))
    requested = {x.upper() for x in args.moduli}
    unknown = requested - {x['id'] for x in catalog}
    if unknown:
        parser.error('Moduli sconosciuti: ' + ', '.join(sorted(unknown)))
    if not (requested or args.tutto or args.guida):
        parser.error('Specificare i moduli oppure --tutto')
    selected = [x for x in catalog if args.tutto or x['id'] in requested]
    if args.guida or args.tutto:
        selected.append({'id': 'Guida_M05', 'latex': 'LaTeX/Guide/Guida_laboratori_M05.tex',
                         'pdf': 'PDF/Guide/Guida_laboratori_M05.pdf'})
    logs = args.log_dir.resolve() if args.log_dir else None
    if logs:
        logs.mkdir(parents=True, exist_ok=True)
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        futures = [pool.submit(compile_one, x, engine, logs) for x in selected]
        errors = []
        for future in futures:
            try:
                future.result()
            except Exception as error:
                errors.append(str(error))
    if errors:
        parser.exit(1, '\n'.join(errors) + '\n')
    print('Compilati ' + str(len(selected)) + ' documenti.')


if __name__ == '__main__':
    main()
