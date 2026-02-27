# Archiv původního webu Potštátský houslový klíč

Obsah stažen z https://www.potstatskyhouslovyklic.cz/ dne 27.2.2025 pro účely předělání webu.

## Struktura

- `*.md` – textový obsah v Markdown formátu (index, ohlasy, kontakt, program, fotogalerie, autorka-irena-krskova, sitemap)
- `mirror/` – původní HTML stránky
- `mirror/img/` – stažené obrázky (46 souborů)
- `mirror/docs/` – stažené dokumenty (PHK přihláška PDF/DOC, Dětský pěvecký sbor PDF)

## Stažení obrázků a dokumentů

Skript `stahni-assety.ps1` stahuje obrázky a dokumenty pomocí curl:

```powershell
powershell -ExecutionPolicy Bypass -File .\old\stahni-assety.ps1
```
