# Rozhodnutia autora

Každé rozhodnutie má jeden riadok s dátumom a dôvodom. Model tento súbor číta na začiatku každej relácie a **nemení ho bez autora**. Rozhodnutia s dátumom „pred 2026-12“ sú prevzaté z predhovoru a z komentárov v `main.typ` a `styl.typ` pri zakladaní wiki. Pôvodný dátum sa nezachoval.

## Kniha ako celok

- pred 2026-12 · Názov *Na stope neznáma*, podnázov *Záhady, legendy a ich vyšetrovanie*, autor Erik Kučera. Zdroj: `main.typ`.
- pred 2026-12 · Kniha ide „treťou cestou“: záhadu nenafukuje ani neodbíja posmechom, zaujíma ju, čo sa tvrdí, odkiaľ sa to vzalo, ako sa to preverovalo a čo vyšlo. Je to jadro knihy (predhovor).
- pred 2026-12 · Tri pravidlá. Výsledok nie je známy vopred, lebo niekedy mali pravdu svedkovia. Svedkom sa nevysmievame, chceme pochopiť, prečo uverili. Kde sa odpoveď nenašla, povieme to otvorene. Dôvod: férovosť ku všetkým stranám (predhovor).
- pred 2026-12 · Osem častí v poradí podľa `main.typ`. Kapitoly nadväzujú len voľne, prvé tri ukazujú spôsob uvažovania, ku ktorému sa kniha vracia (predhovor).
- pred 2026-12 · Päť otázok z kap. 1 je kostrou celej knihy. Neskoršie kapitoly sa na ne odvolávajú a spresňujú ich, pozri [[pojmy/pat-otazok]].
- pred 2026-12 · Zdroje: predovšetkým pôvodné dokumenty a práce ľudí, ktorí prípady vyšetrovali. Knihy, ktoré záhady šírili, sa citujú tiež, aby bolo jasné, čo presne sa tvrdilo (predhovor).
- pred 2026-12 · Po dopísaní každej časti prejde text nezávislou kontrolou: odbornou, jazykovou, čitateľskou a z hľadiska korektnosti voči svedkom (predhovor).

## Stavba kapitoly

- pred 2026-12 · Každá kapitola sa začína úvodnou scénou zo skutočnej udalosti (`#uvodna-scena`, kurzíva) (predhovor).
- pred 2026-12 · Karta prípadu podľa časti: I – III spis prípadu, IV spis nálezu (výklad odborníkov vedľa alternatívneho), V spis obvinenia, VI spis legendy (oddeľuje jadro od nánosov, prezradí viac), VII spis udalosti (aj s úradným záverom, ktorý ešte nie je verdiktom), VIII spis skúšky. Karta odpoveď neprezrádza, tá príde až na konci (predhovor).
- pred 2026-12 · Stupnica verdiktov. Ako ďaleko sa vyšetrovanie dostalo: *vysvetlené, pravdepodobne vysvetlené, väčšinou vysvetlené* (pri skupine prípadov), *čiastočne vysvetlené, nevysvetlené – chýbajú údaje*. Čím prípad bol: *podvrh, omyl, skutočný objav, skutočné javy, justičný omyl, legenda, legenda s jadrom pravdy, mýtus*. Ak má kapitola dve veci, každá dostane verdikt zvlášť (predhovor).
- pred 2026-12 · Pri templároch (kap. 30) nie je verdikt, lebo by tam nemal zmysel (predhovor).
- pred 2026-12 · Za verdiktom nasleduje niekedy krátky most alebo zhrnutie časti. Kapitolu uzatvárajú rámčeky *Na cestách*, *Na zamyslenie* a *Zhrnutie* (predhovor).
- pred 2026-12 · Rámčeky podľa častí: *Skúsili to* vo IV. časti, *Hlas obvinených* a *Pochybovač svojej doby* v V. časti, *Ako to funguje?* v VII. časti, *Ako sa robí trik* a *Čo sa deje v hlave* v VIII. časti (predhovor, `styl.typ`).
- pred 2026-12 · *Čo by ste usúdili vy?* predloží stopy pred vysvetlením. Odpoveď prichádza najneskôr o stranu či dve ďalej. Nie je v každej kapitole (predhovor, `styl.typ`).
- pred 2026-12 · Súvislosť so Slovenskom patrí skôr do bežného textu, rámček *A u nás* len výnimočne (`styl.typ`).
- pred 2026-12 · *Dôležité* (`dolezite-box`) a odkazy na videá (`#video`) len výnimočne, videá hlavne v časti o UFO (`styl.typ`).
- pred 2026-12 · Mapy majú vlastné číslovanie a vlastný zoznam na konci knihy (predhovor).

## Mená, citáty, obrázky

- pred 2026-12 · Ruské, čínske a kórejské mená sa prepisujú podľa slovenských pravidiel (Ďatlov, nie Dyatlov). Mená z jazykov s latinkou ostávajú v pôvodnej podobe. Ustálený slovenský tvar má prednosť (Čachtická pani, Bermudský trojuholník, yeti) (predhovor).
- pred 2026-12 · Citáty z cudzojazyčných prameňov sú vo vlastnom preklade, pri niektorých sa v zátvorke uvádza, z akého jazyka či prekladu (predhovor).
- pred 2026-12 · AI ilustrácie ukazujú opisy svedkov alebo scény bez fotografie. V popise sú tak označené a sú zámerne kreslené, nie fotorealistické. Nie sú dôkazom (predhovor).
- pred 2026-12 · Popis obrázka uvádza autora, zdroj a to, či je dielo voľné. Obrázky s licenciou CC sa uvádzajú aj v `zdroje-obrazkov.typ` s odkazom na licenciu (predhovor, `zdroje-obrazkov.typ`).
- pred 2026-12 · Dve verzie knihy: „osobna“ s fotografiami, ktoré sú v EÚ ešte chránené, a „web“, kde ich nahradí schéma alebo ilustrácia. Prepínač je `#nastav-verziu` v `main.typ` alebo `--input verzia=web` (`main.typ`, `styl.typ`).
- pred 2026-12 · Kniha je určená na osobné použitie (titulná strana, predhovor).

## Práca s modelom (z pokynov autora)

- 2026-12-14 · Kniha sa vedie ako LLM wiki: `raw/` → `wiki/` → `CLAUDE.md`. Dôvod: aby sa fakty, mená, pojmy a rozhodnutia nestrácali medzi reláciami.
- 2026-12-14 · Ku každej kapitole sa najprv pošle plán na schválenie.
- 2026-12-14 · Hlas knihy sa drží cez etalón a ukážky, nie cez zošnurované štýlové pravidlá a čísla, lebo tie spôsobujú tiky a schematickosť.
- 2026-12-14 · Narativné prvky (úvodná scéna, nadväznosť, odsek o význame, poučná záverečná podkapitola, most) a rámčeky sa nevyhadzujú tam, kde sa hodia. Bez nich sa kniha zvrhne na suchú kroniku.
- 2026-12-14 · AI ilustrácie: model pošle autorovi prompt v angličtine a autor ich vygeneruje sám. Jeho AI obrázky ostávajú v origináli.
- 2026-12-14 · Fotografie z Wikimedie sa ukladajú s najviac 1000 px na šírku. Licencie overuje najprv model sám, autorovi pošle len tie, ktoré sa overiť nedajú. Keď sa obrázok nedá stiahnuť, napíše presný súbor alebo odkaz.
- 2026-12-14 · Autorovi sa posielajú len zmenené súbory.
- 2026-12-14 · Nezávislé kontroly agentmi sa robia len po veľkých častiach a na pokyn autora. Lint wiki tiež len na pokyn.
- 2026-12-14 · Etalónom sú kap. 1 a 2. Autor potvrdil.
- 2026-12-14 · Most k ďalšej kapitole ostáva tam, kde je: do kap. 28 pred verdiktom, od kap. 29 za ním. Rozhodol autor.
- 2026-12-14 · Webová verzia: fotografie z Cottingley (kap. 1) ostávajú bez náhrady cez `podla-verzie`. Rozhodol autor.
- 2026-12-14 · Prechyľovanie ženských priezvisk podľa doterajšej praxe knihy, pozri [[styl/jazyk]]. Text knihy sa kvôli tomu nemení. Autor nechal prax na model.
- 2026-12-14 · Šablóna bookly sa aktualizovala na 5.3.1 (najnovšia v Typst Universe). Vzhľad nadpisov kapitol ostáva ako v 5.1.1 (ovál na celú šírku textu, pozri `nadpis-kapitoly` v `styl.typ`). Rozhodol autor (aktualizácia), vzhľad zachovaný, aby sa kniha nezmenila.
- 2026-12-15 · Kvôli čitateľnosti sa prestavujú len kap. 38 a ďalšie (39, 39b, 40, 41, 42). Predošlé kapitoly a epilóg ostávajú bez zmeny. Metóda: prestavať, nie prepísať. Žiadne nové fakty ani výklad, výhrada ostáva, ale raz a na svojom mieste. Ťažké miesto sa smie stručne vysvetliť, ak to dokladá prameň. Kontrola strojová a nezávislá kontrola vernosti. Rozhodol autor.
- 2026-12-15 · Prestavba sa rozširuje na kap. 30 – 37 okrem 36 (Mary Celeste), rovnakým postupom ako pri kap. 38. Mená sa nevypúšťajú. Vecné chyby, ktoré pri kontrole vyjdú najavo, sa opravujú s prameňom. Rozhodol autor.
