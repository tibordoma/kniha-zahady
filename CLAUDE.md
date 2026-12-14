# Na stope neznáma – schéma knihy

Populárno-náučná kniha o záhadách (Erik Kučera), písaná v Typste. Je to zbierka detektívnych príbehov, v ktorých nejde o vraha, ale o otázku, ako vieme to, čo vieme: čo presne sa tvrdí, odkiaľ sa to vzalo, ako sa to preverovalo a čo z toho vyšlo. Je pre zvedavého laika. Tón je pútavý, rozprávačský a férový ku všetkým stranám: kniha nesúdi a nevysmieva sa svedkom ani veriacim, snaží sa pochopiť, prečo uverili, a otvorene povie, kde sa odpoveď nenašla. Pred akoukoľvek prácou si prečítaj predhovor (`typst/kapitoly/predhovor.typ`), kde to autor opisuje sám.

## Etalón

Etalónom sú kapitoly 1 (Víly z Cottingley) a 2 (Keď mali pravdu svedkovia), `typst/kapitoly/ch01.typ` a `ch02.typ`. Pred písaním každej kapitoly ich čítaj celé, nie výťah. Pred písaním konkrétnej časti čítaj zodpovedajúci kúsok etalónu znova a po každom zhustení kontextu tiež. Hlas knihy sa drží cez ukážky (`wiki/styl/hlas.md`), nie cez pravidlá.

## Začiatok každej relácie

`wiki/index.md` → posledné záznamy v `wiki/log.md` → `wiki/rozhodnutia.md` → stránka rozpracovanej kapitoly. Nič sa nerekonštruuje zo zhrnutí konverzácie.

## Postup kapitoly

1. Prečítať index, log, rozhodnutia, stránku kapitoly a stránky susedných kapitol.
2. Poslať autorovi plán (a anglický prompt na AI ilustrácie, ak treba). Po schválení ho zapísať na stránku kapitoly.
3. Rešerš: pramene do `raw/`, fakty na stránky osôb, prípadov, miest a prameňov, nie do textu kapitoly.
4. Pred písaním čítať celý etalón, `styl/hlas.md`, `styl/jazyk.md` a stránky pojmov a osôb, ktoré kapitola použije.
5. Kapitolu písať z wiki. Pri každom pojme a osobe skontrolovať, či už nie sú vysvetlené inde.
6. Až nad hotovým konceptom ho prejsť proti `styl/drift.md` a `styl/jazyk.md`.
7. Preložiť knihu (`typst compile typst/main.typ`), skontrolovať sadzbu a poslať autorovi len zmenené súbory. Sadzba sa kontroluje len s písmom Lato so slovenskými znakmi (`apt-get install fonts-lato`). S náhradným písmom vychádzajú iné zlomy aj počet strán.
8. Aktualizovať stránku kapitoly (stav, verdikt, mosty), nové osoby, pojmy a `index.md` a zapísať riadok do `log.md`.

Lint (rozpory medzi wiki a textom, dvakrát vysvetlené pojmy, mosty, čísla kapitol, jazyk) robiť len na pokyn autora. Výsledkom je zoznam nálezov, opravy prídu až po schválení.

## Kde čo je

- `typst/`: samotná kniha (`main.typ`, `styl.typ`, `kapitoly/`, `obrazky/`, `literatura.bib`)
- `raw/`: stiahnuté pramene, PDF, wikitexty licencií. Nemenia sa.
- `wiki/`: pomôcka na písanie, nie druhá kniha. Obsahuje `index.md`, `log.md`, `rozhodnutia.md`, `styl/`, `kapitoly/`, `pripady/`, `osoby/`, `pojmy/`, `miesta/`, `pramene/` a `obrazky/`. Odkazy sa píšu ako `[[osoby/harry-price]]`.

## Čo sa nemení bez autora

Všetko v `wiki/rozhodnutia.md` (stupnica verdiktov, typy kariet, verzie knihy, prepis mien…). Tento súbor model nikdy nemení bez autora. Nové rozhodnutie zapíše len vtedy, keď ho autor vysloví.
