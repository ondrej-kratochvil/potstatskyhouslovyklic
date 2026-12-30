#!/usr/bin/env python3
"""Kontrola statického webu: místní odkazy, obrázky, kotvy a cizí skripty bez integrity.

    python tests/kontrola.py
"""
import html.parser
import os
import sys
import urllib.parse

KOREN = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
chyby = []


class Stranka(html.parser.HTMLParser):
    def __init__(self):
        super().__init__()
        self.odkazy, self.kotvy, self.skripty = [], set(), []

    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        if a.get('id'):
            self.kotvy.add(a['id'])
        for klic in ('href', 'src'):
            if a.get(klic) and not (tag == 'link' and a.get('rel') == 'preconnect'):
                self.odkazy.append(a[klic])
        if tag == 'script' and a.get('src') and urllib.parse.urlsplit(a['src']).netloc:
            self.skripty.append((a['src'], a.get('integrity')))


stranky = {}
for soubor in os.listdir(KOREN):
    if soubor.endswith('.html'):
        p = Stranka()
        with open(os.path.join(KOREN, soubor), encoding='utf-8') as f:
            p.feed(f.read())
        stranky[soubor] = p

for soubor, p in stranky.items():
    for src, integrita in p.skripty:
        if not integrita:
            chyby.append(f'{soubor}: cizí skript bez integrity {src}')
    for odkaz in p.odkazy:
        u = urllib.parse.urlsplit(odkaz)
        if u.scheme or u.netloc:
            continue
        cesta = urllib.parse.unquote(u.path)
        if cesta and not os.path.isfile(os.path.join(KOREN, cesta)):
            chyby.append(f'{soubor}: chybí soubor {odkaz}')
        cil = cesta or soubor
        if u.fragment and cil in stranky and u.fragment not in stranky[cil].kotvy:
            chyby.append(f'{soubor}: chybí kotva {odkaz}')

for c in chyby:
    print('CHYBA', c)
print(f'stránek: {len(stranky)}, chyb: {len(chyby)}')
sys.exit(1 if chyby or not stranky else 0)
