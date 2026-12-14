# Log

Chronologický záznam: dátum, čo sa urobilo, čo ostalo otvorené. Nové záznamy pribúdajú na koniec. Každý sa začína riadkom `## [RRRR-MM-DD] druh | téma`, aby sa dal nájsť príkazom `grep "^## \[" wiki/log.md | tail -5`. Druhy: založenie, plán, rešerš, písanie, kontrola, lint, oprava.

## [2026-12-14] založenie | Kniha rozbalená a založená LLM wiki

**Urobené**
- Archív `zahady.zip` + `.z01 – .z03` rozbalený do `typst/` (381 súborov, všetky prešli kontrolou CRC). Delené časti archívu sú z pracovného stromu odstránené, v histórii gitu ostávajú.
- Kniha sa z `typst/main.typ` preloží bez chýb (balík `typst` 0.15.2 pre Python, šablóna `@preview/bookly:5.1.1`; písmo Lato v prostredí chýbalo, sadzba teda nebola kontrolovaná vizuálne).
- Založená štruktúra `CLAUDE.md`, `raw/`, `wiki/` podľa vzoru LLM Wiki (A. Karpathy).
- Stránky kapitol, prípadov, osôb, obrázkov a zoznam prameňov sú **vygenerované skriptom z textu knihy**: podkapitoly, verdikty, mosty, karty prípadov, karty osobností, popisy obrázkov, citácie. Údaje sa pri tom proti prameňom znova neoverovali.
- Ručne napísané: `rozhodnutia.md` (z predhovoru, `main.typ`, `styl.typ` a pokynov autora), `styl/hlas.md` (úryvky z kap. 1 a 2), `styl/jazyk.md`, `styl/drift.md` (prázdny), stránky pojmov.

**Otvorené**
- Etalón: navrhnuté kap. 1 a 2. Čaká sa na potvrdenie autora. *(vyriešené, pozri nižšie)*
- Mosty: do kap. 28 stojí most k ďalšej kapitole **pred** verdiktom, od kap. 29 **za** ním (kap. 30 verdikt nemá) (tak to opisuje aj predhovor: „Za verdiktom nasleduje niekedy krátky most“). Zjednotiť, alebo nechať?
- Webová verzia: fotografie z Cottingley (`01-01`, `01-02`, `01-05`, `01-06`) sú v EÚ chránené a nemajú náhradu cez `podla-verzie`. Náhradu má zatiaľ len kap. 5.
- Súbory obrázkov, ktoré text nepoužíva: `ch37/37-05-spektrum-gulovy-blesk.png`, `ch39/39-04-cock-lane-1762.jpg`, `ch39/39-05-epworth.jpg` (a `obalka.png`/`.svg`, ktoré sú zrejme zdrojmi obálky).
- Prechyľovanie ženských priezvisk je zistené z textu. Autor ho ani prípadné výnimky zatiaľ výslovne nepotvrdil (`styl/jazyk.md`).
- Komentár v `main.typ` pri kap. 13 („sem patria aj krycie spomienky“) je už splnený: krycie spomienky sú vysvetlené v rámčeku o Strieberovi a v texte za ním. Pracovné komentáre v `main.typ` treba prečistiť, keď to autor schváli.
- Stránky osôb, prípadov a miest zatiaľ nemajú overené údaje so značkami ISTÉ / SPORNÉ / NEOVERENÉ. Dopĺňajú sa pri práci s kapitolou.

## [2026-12-14] oprava | Odpovede autora na otvorené otázky

**Urobené**
- Etalón kap. 1 a 2 potvrdený. Umiestnenie mostov a webová verzia Cottingley ostávajú, ako sú. Všetko je zapísané v `rozhodnutia.md`.
- Zmazané nepoužité súbory obrázkov:
  - `ch39/39-04-cock-lane-1762.jpg` a `ch39/39-05-epworth.jpg` boli bajtovo zhodné kópie `ch39b/39b-03-english-credulity.jpg` a `ch39b/39b-05-epworth.jpg`. Zrejme zvyšok po oddelení kap. 39b.
  - `ch37/37-05-spektrum-gulovy-blesk.png` nebol obrázok, ale chybová HTML stránka Wikimedie (sťahovanie zlyhalo).
- Prechyľovanie: prax zistená z textu je zapísaná v `styl/jazyk.md` (vrátane výnimky pre Salem 1692). Text knihy sa nemenil.

**Otvorené**
- Pôvodne zamýšľaný obrázok 37-05 (spektrum): či ho nahradiť schémou súvislého a čiarového spektra k rámčeku *Ako to funguje?* v kap. 37. Rozhodne autor.
