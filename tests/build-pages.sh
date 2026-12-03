#!/usr/bin/env bash
set -euo pipefail
output="$(mktemp -d "${TMPDIR:-/tmp}/tech-t1-pages.XXXXXX")"
install -D -m 0644 sites/index.html "$output/index.html"
install -D -m 0644 activaction-pilot/index.html "$output/activaction-pilot/index.html"

python3 - "$output" <<'PY'
from pathlib import Path, PurePosixPath
from zipfile import ZipFile
from html import escape
import re
import sys

out = Path(sys.argv[1])
pages = {
    'maquette-accueil-activaction.html',
    'maquette-co-explo.html',
    'maquette-formulaire-co-explo.html',
}
assets = re.compile(r'maquettes/images/[A-Za-z0-9_.-]+\.(?:png|webp|svg)\Z', re.I)
guard = """<meta name="robots" content="noindex,nofollow">
<meta name="referrer" content="no-referrer">
<meta http-equiv="Content-Security-Policy" content="default-src 'none'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; img-src 'self' data:; connect-src 'none'; form-action 'none'; base-uri 'none'">
<style>:root{font-family:Tahoma,Arial,sans-serif}.demo-alert{background:#fff4e8;color:#4b2517;padding:.65rem 1rem;margin:0;text-align:center;font:700 .95rem Tahoma,Arial,sans-serif}</style>
"""
with ZipFile('maquettes-activaction.zip') as archive:
    seen = set()
    for entry in archive.infolist():
        path = PurePosixPath(entry.filename)
        if path.as_posix() != entry.filename or '..' in path.parts or path.is_absolute():
            continue
        page = len(path.parts) == 2 and path.parts[0] == 'maquettes' and path.name in pages
        if not (page or assets.fullmatch(entry.filename)):
            continue
        if entry.filename in seen or entry.file_size > 2_000_000 or (entry.external_attr >> 16) & 0o170000 == 0o120000:
            raise SystemExit(f'Unexpected ZIP entry: {entry.filename}')
        seen.add(entry.filename)
        data = archive.read(entry)
        if page:
            html = data.decode('utf-8')
            html = re.sub(r'<link\b[^>]*fonts\.(?:googleapis|gstatic)\.com[^>]*>\s*', '', html, flags=re.I)
            html = re.sub(r"(['\"]?)Raleway\1", 'Tahoma', html, flags=re.I)
            html, n = re.subn(r'<head\b[^>]*>', lambda m: m[0] + '\n' + guard, html, count=1, flags=re.I)
            if n != 1:
                raise SystemExit('Missing head')
            html = re.sub(r'(<body\b[^>]*>)', lambda m: m[0] + '\n<p class="demo-alert">Démo pédagogique Tech T1. Ceci n’est pas le site officiel d’Activ’Action.</p>', html, count=1, flags=re.I)
            if 'formulaire' in path.name:
                html = html.replace('Merci, c\'est noté !', 'Simulation terminée')
                html = re.sub(r'Votre pré-inscription à Co-Explo\s*<span id="done-city"></span>est bien enregistrée\.', 'Aucune inscription réelle n’a été envoyée ni enregistrée. <span id="done-city"></span>', html, count=1)
                html = re.sub(r'(autocomplete=")[^"]+(")', r'\g<1>off\2', html)
            data = html.encode('utf-8')
        elif path.suffix.lower() == '.svg' and re.search(rb'<\s*(script|foreignObject)\b|\bon[a-z]+\s*=|(?:xlink:)?href\s*=', data, re.I):
            raise SystemExit('Unsupported SVG contents')
        dest = out.joinpath(*path.parts)
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_bytes(data)
    if not {f'maquettes/{p}' for p in pages}.issubset(seen):
        raise SystemExit('ZIP missing required HTML pages')
for name, target in {
    'activaction-org': '../maquettes/maquette-accueil-activaction.html',
    'activaction-org/ateliers': '../../maquettes/maquette-accueil-activaction.html#prochains',
    'co-explo': '../maquettes/maquette-co-explo.html',
}.items():
    dest = out / name / 'index.html'
    dest.parent.mkdir(parents=True, exist_ok=True)
    href = escape(target, quote=True)
    dest.write_text(f'<!doctype html><html lang="fr"><meta charset="utf-8"><meta name="robots" content="noindex"><meta http-equiv="refresh" content="0;url={href}"><title>Accéder à la maquette</title><p><a href="{href}">Ouvrir la maquette</a></p></html>', encoding='utf-8')
PY
touch "$output/.nojekyll"
printf '%s\n' "$output"
