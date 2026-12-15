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

## [2026-12-14] písanie | Kap. 37: schéma spektier (obr. 37-05)

**Urobené**
- Nová schéma `typst/obrazky/ch37/37-05-spektra.svg`: súvislé spektrum žiarovky a čiarové spektrá vodíka a sodíka. Spodný pás je vymyslený príklad skúmaného svetla. Schéma je vložená pred rámček *Ako to funguje?* v podkapitole o hypotézach a v rámčeku pribudol len odkaz „(obrázok~@fig:spektra)“. Iný text kapitoly sa nemenil.
- Schému posúdil nezávislý recenzent (odborník na optickú spektroskopiu), ktorý sledoval aj prekrývanie. Polohy a farby čiar sú správne, vizuálne sa nič neprekrýva a obrázok nezdvojuje výklad inde v knihe (kap. 2 má len jednovetú zmienku o spektrometroch).
- Podľa posudku opravené:
  - riadok „Neznáme svetlo“ premenovaný na „Skúmané svetlo (vymyslený príklad)“, aby ho čitateľ nepovažoval za meranie z Hessdalenu;
  - nadpis zmenený na „Spektrum prezradí, ktoré prvky svietia“;
  - pri sodíku je jedna čiara, popis vysvetľuje, že v skutočnosti sú dve;
  - fialové čiary zosvetlené, pás žiarovky menej stmavený;
  - popis vysvetľuje prerušované spojnice.

**Otvorené** (návrhy recenzenta k pôvodnému textu, nezmenené, rozhodne autor)
- Rámček: „Žiariaci plyn vyžaruje len niektoré farby“ platí pre riedky plyn. Plameň a rozžeravený prach dávajú pás aj čiary naraz, a práve o horení a prachu sú hypotézy v tejto kapitole. Návrh: „Žiariaci riedky plyn…“.
- Rámček: veta o Haugeovom spektre takmer doslova opakuje text o pol strany vyššie. Návrh: skrátiť ju na „Ani Haugeho spektrum z roku 2007 nerozhodlo.“
- Rámček opakuje čínske meranie guľového blesku z kap. 2. Je to vedomý spätný odkaz, dá sa skrátiť.
- Kap. 2 píše „spektrometre“, rámček v kap. 37 „spektrografmi“. Zjednotiť?
- Nadpis podkapitoly „Brown Mountain a Marfa: …“ sa v sadzbe delí („vysvet-liť“). Prejaví sa to len pri chýbajúcom písme Lato? Overiť u autora.
- Nápad: sodík svieti aj v oranžových pouličných lampách, ktoré spektrometer našiel pri Marfe. Jedna veta by mohla tieto dve miesta prepojiť.

## [2026-12-14] oprava | Písmo Lato pre kontrolu sadzby

**Urobené**
- Nainštalované písmo Lato 2.015 (`fonts-lato`). Má všetky slovenské znaky v reze normálnom, tučnom, kurzíve aj tučnej kurzíve. V PDF sú teraz vložené rezy Lato Regular, Bold, Italic, BoldItalic a Heavy.
- S Lato má kniha 749 strán. Predchádzajúce kontroly s náhradným písmom dávali 705 strán, takže čísla strán v starších záznamoch neplatia.
- Delenie nadpisu „Brown Mountain a Marfa: … vysvet-liť“ s Lato zmizlo, bola to chyba náhradného písma.
- Schéma 37-05 prekreslená písmom Lato (predtým Carlito). Pásy sú posunuté doprava, aby sa nedotýkali dlhšieho nápisu. Obrázok je na tlačenej strane 527.
- Jediné varovanie prekladu: chýba matematické písmo „Lete Sans Math“ (nastavené v `main.typ`). Kniha nemá nijaký vzorec, takže na sadzbu to nemá vplyv.

## [2026-12-14] oprava | Aktualizácia bookly 5.1.1 → 5.3.1

**Urobené**
- Všetky importy (`main.typ`, `styl.typ`, 49 súborov v `kapitoly/`) prepnuté na `@preview/bookly:5.3.1`, najnovšiu verziu v Typst Universe.
- Zmeny šablóny, ktoré si vyžiadali zásah:
  - **Jazyk:** bookly 5.3 pozná len en, de, fr, es, it, pt, zh a pri inom jazyku nastaví text na angličtinu. Celá kniha by sa delila podľa anglických pravidiel („Nor-mandii“). Oprava: `#set text(lang: "sk")` v `main.typ` hneď za šablónou.
  - **Nadpis kapitoly:** bookly 5.3 obmedzuje ovál s názvom na 80 % šírky, takže sa aj krátke názvy lámali na 2 – 3 riadky (napr. „…Sherlocka / Holmesa“, „Mokele- / -mbembe“). Oprava: vlastné pravidlo `nadpis-kapitoly` v `styl.typ`, prevzaté z témy modern 5.3.1, s oválom na celú šírku. Text sa pod nadpisom posunie nižšie, len keď má názov viac ako dva riadky.
  - Pravidlo musí samo otvárať kapitolu na pravej strane, lebo obchádza `headings-on-odd-page` z bookly.
- Kontrola: všetkých 748 strán porovnaných obrazovo so zostavením na 5.1.1 (písmo Lato) a text porovnaný cez `pdftotext`. Počet strán aj všetky zlomy riadkov a strán sú zhodné. Líši sa len toto:
  - **Kap. 10:** trojriadkový názov sa v 5.1.1 prekrýval s úvodnou scénou („Arnolda“ zasahovalo do textu). Teraz je text nižšie a prekrytie zmizlo.
  - Dvojriadkové ovály (kap. 8, 19, 21) majú o niečo menej zaoblené konce (tvar podľa 5.3.1).
  - Číslo strany na párnych stranách už nie je odsadené ako začiatok odseku, sedí na okraji textu (oprava v bookly).
  - Titulná strana je sadzená trochu inak (zmena v bookly).

**Otvorené**
- Kód nadpisu kapitoly v `styl.typ` je kópia z témy bookly. Pri ďalšej aktualizácii bookly ho treba porovnať s novou témou.
- Ručný zlom na nepárnu stranu pred Obsahom a úprava vzorcov v texte (`main.typ`) sú v bookly 5.3 už vyriešené priamo v šablóne. V `main.typ` ostávajú, neškodia. Odstrániť ich možno pri najbližšom upratovaní.
- Varovanie „unknown font family: lete sans math“ ostáva (kniha nemá vzorce).

## [2026-12-14] kontrola | Čitateľnosť kapitol – kroky 1 a 2

**Urobené**
- Na podnet autora (kap. 38 sa číta ťažko, podobne aj 37 a 36) som zmeral všetky kapitoly. Výsledky sú v [[analyzy/citatelnost-2026-12-14]], skripty v `nastroje/citatelnost/`.
- Kap. 35 – 42 majú výrazne dlhšie odseky, viac kľukatých odsekov (myšlienka sa otočí 3× a viac) a kap. 38, 39b a 40 sú takmer dvojnásobne dlhé s veľkým obsadením.
- Skoky medzi odsekmi ani preťaženie faktami meranie nepotvrdilo.

**Otvorené**
- Krok 3 (slepé párové čítanie agentmi) a krok 4 (autorova slepá kontrola) čakajú na rozhodnutie autora.
- Úpravy kapitol až po potvrdení. Typické prípady potom zapísať do `styl/drift.md`.

## [2026-12-14] kontrola | Čitateľnosť – krok 3 (slepé čítanie)

**Urobené**
- 99 slepých párových porovnaní (5 čitateľov) a anotácia odsekov kap. 38, 37, 36 a kontrolných 14 a 2 (2 čitatelia). Výsledky sú v [[analyzy/citatelnost-2026-12-14]].
- Najťažšie sa čítajú kap. 41, 40, 30, 39, 42 a 39b, kap. 38 a 37 sú pod dobrými kapitolami, kap. 36 je v poriadku.
- Hlavný vzorec: spor strán rozprávaný ako prestrelka v jednom odseku (veľa mien, výhrady, pripisovanie, chýbajúci prechod).

**Otvorené**
- Krok 4: čaká sa na kód z autorovho slepého testu (`analyzy/slepy-test-citatelnosti.html`).
- Úpravy kapitol až po schválení prístupu autorom.

## [2026-12-14] kontrola | Čitateľnosť – krok 4 (autorov slepý test) a záver

**Urobené**
- Autor v slepom teste ani raz neuprednostnil úsek z konca knihy pred dobrou kapitolou: 3 jasné voľby pre kap. 14, 14 a 1, inak remízy. Je to v súlade s krokmi 1 – 3. Záver je v [[analyzy/citatelnost-2026-12-14]].
- Záver: problém je v stavbe odsekov a kapitol (spory ako prestrelka, veľa mien, výhrady v toku, chýbajúce prechody, dĺžka kap. 38, 39b, 40), nie vo vetách.

**Otvorené**
- Úpravy kapitol, poradie podľa závažnosti: 41, 40, 39, 42, 39b, 30, 38, 37. Ku každej najprv plán na schválenie, po prvých úpravách zápis do `styl/drift.md` a opakované meranie.

## [2026-12-14] písanie | Kap. 38 nanečisto (prestavba bez nových faktov)

**Urobené**
- Autor rozhodol: upravovať len kap. 38 a ďalšie (39, 39b, 40, 41, 42), predošlé kapitoly nechať tak.
- Metóda: prestavať, nie prepísať. Len presuny, delenie odsekov a spojovacie formulácie, žiadne nové fakty ani výklady. Výhrada ostáva, ale raz a na svojom mieste. Kontroly: strojová (citácie, čísla, citáty, mená) a nezávislá kontrola vernosti agentom (dvakrát).
- Návrh: `navrhy/ch38-nanecisto.typ`, zoznam zmien `navrhy/ch38-zmeny.md`. Originál nezmenený. Prvá kontrola vernosti našla 3 problémy a jemné posuny, všetky sú opravené. Druhá kontrola je čistá.

**Otvorené**
- Autor číta návrh. Podľa jeho dojmu sa rozhodne, či metóda stačí, alebo treba aj krátenie epizód (na rozhodnutie autora).
- Tri miesta, ktoré by si žiadali zásah do obsahu, sú v `ch38-zmeny.md` (Saul, „dve tvrdenia“, oprava rokov).

## [2026-12-15] písanie | Kap. 38 nanečisto: tri vysvetlenia s prameňmi

**Urobené**
- Autor návrh kap. 38 prijal („určite omnoho lepšie“) a požiadal stručne vysvetliť tri ťažké miesta bez tvrdenia čohokoľvek navyše, s prameňom.
- Pramene stiahnuté do `raw/`: `houdini1924.txt`, `doyle1926.txt`, `kellock1928.txt` (archive.org, OCR) a `pbs-houdini-timeline.txt`. Kellock 35 rokov nedokladá, opakuje legendu o narodení v Appletone. Stránka Library of Congress automatické stiahnutie odmietla.
- Doplnený prameň `pbs-houdini` do `typst/literatura.bib`. Založené stránky [[pramene/houdini1924]], [[pramene/doyle1926]], [[pramene/pbs-houdini]].
- Vysvetlenia sú v `navrhy/ch38-nanecisto.typ`, prehľad je v `navrhy/ch38-zmeny.md`.

**Otvorené**
- Po schválení autorom: nahradiť `typst/kapitoly/ch38.typ` návrhom a pokračovať kap. 39, 39b, 40, 41, 42 rovnakou metódou.
- Karta osobnosti Houdiniho („Narodil sa ako Erik Weisz v Budapešti“) nemá prameň. PBS dokladá narodenie v Budapešti (ako Ehrich Weiss), nie maďarskú podobu mena.

## [2026-12-15] písanie | Kap. 38 nahradená schváleným návrhom

**Urobené**
- `typst/kapitoly/ch38.typ` nahradená návrhom (prestavba a tri vysvetlenia s prameňmi). Zoznam zmien ostáva v `navrhy/ch38-zmeny.md`. Kniha sa prekladá, 748 strán.
- Do `styl/drift.md` zapísané prvé dva skutočné príklady (prestrelka v jednom odseku, výsledok až na konci výhrad).

**Otvorené**
- Pokračuje kap. 39. Kap. 42 autor navrhol vynechať v domnienke, že vyšla dobre. V slepom porovnaní však bola medzi najťažšími (−0,89), autor dostal túto informáciu. Epilóg ostáva bez zmeny (rozhodnutie autora).

## [2026-12-15] písanie | Kap. 39, 39b, 40, 41, 42 nanečisto

**Urobené**
- Všetky kapitoly od 39 po 42 sú prestavané rovnakou metódou ako kap. 38: len delenie odsekov, zopakovanie citácie pri novom odseku a pri kap. 41 jedna veta s vysloveným podmetom („Rey však pridal…“). Text bez citácií je inak s originálmi doslovne zhodný.
- Každú kapitolu skontroloval nezávislý agent. Opravené nálezy:
  - kap. 40: zrušený presun viet v Enfielde, ktorý pripísal Brittlove tvrdenia nesprávnemu listu;
  - kap. 41: dve chybné citácie;
  - kap. 42: citácia pri vežiach doplnená na `@kress1977 @stillman1975`, citácia pri liste Soalovho brata odstránená, delenie pri „Výbor vypočítal“ vrátené;
  - kap. 39b: delenie pri Rosenheime vrátené (*Spiegel* lampy na chodbe neuvádza, overené na spiegel.de).
- Kap. 39: citácie `@price1940` overené v `raw/price1940.txt` (nový prameň v `raw/`).
- Meranie po prestavbe: priemerná dĺžka odseku v kap. 38 – 42 je 76 – 91 slov (predtým 116 – 149), v dobrých kapitolách je 74 – 98. Pokles „kľukatých odsekov“ je čiastočne mechanický, lebo sa počítajú po odsekoch.
- Zoznamy zmien a nálezy na overenie sú v `navrhy/ch39-zmeny.md` až `ch42-zmeny.md`.

**Otvorené**
- Autor číta návrhy. Po schválení nahradiť `typst/kapitoly/ch39 – ch42`.
- Vecné nálezy pre autora (nezmenené):
  - kap. 39: „myši“ vs. Priceove „rats“ a dve vety o prvom večere;
  - kap. 41: „obe vrstvy“, hoci sú tri;
  - kap. 42: „Buxtonský výbor“.

## [2026-12-15] písanie | Kap. 39 – 42 nahradené návrhmi, tri vecné opravy

**Urobené**
- `typst/kapitoly/ch39.typ`, `ch39b.typ`, `ch40.typ`, `ch41.typ` a `ch42.typ` nahradené schválenými návrhmi. Zoznamy zmien ostávajú v `navrhy/`.
- Tri vecné opravy s prameňom, overené nezávislou kontrolou:
  - kap. 39: čiarky a myši podľa Priceovej knihy (pozorovateľ z BBC, Price myši uverejnil a odbil);
  - kap. 41: veta, ktorá definuje dve vrstvy zápisov;
  - kap. 42: „Výbor, ktorý skúšal sestry v Buxtone, vypočítal…“.
- Založená stránka [[pramene/price1940]].

**Otvorené**
- Kap. 39: „Prvý večer v Borley sa udialo viac ako za celý predchádzajúci rok“ sa v Priceovi nenašlo (možno Dingwall a kol. 1956 alebo vlastné zhrnutie autora).
- Ostatné citácie, ktoré chýbali už v origináli, sú v `navrhy/ch39-zmeny.md` až `ch42-zmeny.md`.

## [2026-12-15] písanie | Kap. 35 a 37 nanečisto (prvá dávka prestavby kap. 30 – 37)

**Urobené**
- Prestavba rovnakou metódou ako kap. 38, bez vypúšťania mien:
  - `navrhy/ch35-nanecisto.typ`: len delenie odsekov, jedna veta s vysloveným podmetom („Model Gauma a Puzrina…“);
  - `navrhy/ch37-nanecisto.typ`: delenie odsekov, jedna veta rozdelená na dve, vyslovený podmet pri správe EMBLA, citácia pri batérii presnejšie umiestnená (`@christensen2014` za žiarovkou, `@teodorani2026` za „nikdy nevyšla“).
- Obe kapitoly skontroloval nezávislý agent. Opravené nálezy:
  - kap. 37: vrátený presun viet o zime 1985, ktorý vyznieval ironicky;
  - kap. 35: zlúčené späť delenie pri rádioaktivite, vyškrtnutá neoverená zopakovaná citácia `@buyanov2014`.
- Priemerná dĺžka odseku: kap. 35 je 114 → 83 slov, kap. 37 je 111 → 80 slov.

**Otvorené**
- Autor číta návrhy, po schválení nahradiť `typst/kapitoly/ch35.typ` a `ch37.typ`.
- Vecné nálezy z originálu sú v `navrhy/ch35-zmeny.md` a `ch37-zmeny.md`, napríklad:
  - kap. 37: inžinier so šnúrou nebol s Mansfieldom;
  - kap. 35: „O pol roka neskôr“ sa počíta od júla, nie od októbra 2020.
- Ďalšie dávky: kap. 30 a 31, potom kap. 32 – 34.

## [2026-12-15] písanie | Kap. 35 a 37 nahradené návrhmi, dve vecné opravy

**Urobené**
- `typst/kapitoly/ch35.typ` a `ch37.typ` nahradené schválenými návrhmi. Zoznamy zmien ostávajú v `navrhy/`.
- Dve vecné opravy s prameňom (na pokyn autora):
  - kap. 37: inžinier so šnúrou urobil pokus „už niekoľko rokov predtým“ a nie je „Mansfieldov“ (Mansfield 1971, s. 17);
  - kap. 35: „O pol roka po tlačovej konferencii vyšla štúdia…“ (štúdia vyšla 28. 1. 2021).
- Nový prameň `raw/mansfield1971.txt` a stránka [[pramene/mansfield1971]]. Doplnený zoznam súborov v `raw/README.md`.
- Kniha má po preložení s písmom Lato 748 strán.

**Otvorené**
- Ostatné nálezy z originálu (chýbajúce citácie, drobnosti) sú v `navrhy/ch35-zmeny.md` a `ch37-zmeny.md`.
- Ďalšia dávka: kap. 30 a 31.

## [2026-12-15] písanie | Kap. 30 a 31 nanečisto (druhá dávka)

**Urobené**
- `navrhy/ch30-nanecisto.typ` (11 delení) a `ch31-nanecisto.typ` (7 delení), rovnakou metódou, bez vypúšťania mien.
- Nezávislá kontrola oboch kapitol:
  - kap. 30: vrátené delenia pri Micheletovi a Paludovi a pri Ponsardovi a Pairaudovi;
  - kap. 31: vrátené dve delenia, ktoré by ostali bez citácie, jedno posunuté, dva vyslovené podmety.
- Kap. 30: dve vecné opravy podľa Lizeranda (s. 152 – 153). O rozhovor s Plaisiansom požiadal Molay a náklonnosť tvrdil Plaisians. Molay „dával najavo“ ohromenie. Nový prameň `raw/lizerand1923.txt`.
- Do `rozhodnutia.md` zapísané rozšírenie prestavby na kap. 30 – 37 okrem 36, ako ho vyslovil autor.

**Otvorené**
- Autor číta návrhy. Nálezy z originálu sú v `navrhy/ch30-zmeny.md` a `ch31-zmeny.md`, napríklad Putnamov citát v rámčeku kap. 31 a „pohádal o tridsaťpäť percent“.
- Ďalšia dávka: kap. 32 – 34.

## [2026-12-15] písanie | Kap. 30 a 31 nahradené návrhmi, opravy s prameňom

**Urobené**
- `typst/kapitoly/ch30.typ` a `ch31.typ` nahradené schválenými návrhmi.
- Kap. 31, opravy na pokyn autora:
  - Putnamov citát v rámčeku „Ako to vieme“ podľa prepisu CBS (rok 1889 hovorí komentátor);
  - „pohádal o tridsaťpäť percent“ → „pohádal o honoráre“.
- Kap. 30: vypustené výkladové „obhajobou“ a doplnená citácia Lizerand s. 162 – 165.
- Kniha má s písmom Lato 748 strán.

**Otvorené**
- Zvyšné nálezy sú v `navrhy/ch30-zmeny.md` a `ch31-zmeny.md`.
- Posledná dávka: kap. 32 – 34.

## [2026-12-15] písanie | Kap. 32 – 34 nanečisto (posledná dávka)

**Urobené**
- `navrhy/ch32-nanecisto.typ` (8 delení), `ch33-nanecisto.typ` (1 delenie), `ch34-nanecisto.typ` (5 delení), rovnakou metódou ako kap. 38.
- Nezávislá kontrola všetkých troch kapitol:
  - vrátené alebo posunuté delenia, ktoré menili väzbu textu (Boxall, _Cyclops_, Suslov, Čeľabinsk, Moore, _Sentinel_);
  - v kap. 34 dve vecné spresnenia: „Prvá stopa prišla…“ a „až päťtisíc vtákov za jedinú noc“.
- Kap. 34 je o dve strany dlhšia (zhrnutie prešlo na novú stranu), kniha by mala 750 strán.

**Otvorené**
- Autor číta návrhy. Nálezy z originálu sú v `navrhy/ch32-zmeny.md` až `ch34-zmeny.md`.

## [2026-12-15] písanie | Kap. 32 – 34 nahradené návrhmi, opravy s prameňom

**Urobené**
- `typst/kapitoly/ch32.typ`, `ch33.typ` a `ch34.typ` nahradené schválenými návrhmi. Prestavba kap. 30 – 42 (okrem 36) je tým hotová.
- Opravy s prameňom (na pokyn autora):
  - kap. 33: úlomok z Čebarkuľu asi 540 kg (`@kocherov2014`);
  - kap. 34: Chicago 2023 podľa *Chicago Sun-Times* (`@suntimes2023`), veta o Evanovi Hunterovi oddelená od _Sentinelu_, odkazy na biblické verše.
- Overené a správne: `@kresak1978` pri jamách v rašeline (poznámka na s. 129).
- Kniha má s písmom Lato 750 strán (kap. 34 je o dve strany dlhšia).

**Otvorené (na rozhodnutie autora)**
- Kap. 32: kde sa stratila _Marine Sulphur Queen_ (Mexický záliv podľa textu a mapy, Floridský prieliv podľa pátračov).
- Kap. 34: Hunter bez citácie, „psy a mačky ostali zdravé“, obleky „zo zvyku“.
- Chýbajúce citácie z originálov sú v `navrhy/ch30-zmeny.md` až `ch42-zmeny.md`.

## [2026-12-15] písanie | Kap. 32: _Marine Sulphur Queen_ po rešerši

**Urobené**
- Na pokyn autora hlbšia rešerš. Posledná poloha lode bola v Mexickom zálive (25°45′ s. š., 86° z. d.), trosky sa našli 12 míľ juhozápadne od Key West. Pobrežná stráž uzavrela, že sa loď stratila zrejme na ceste do Floridského prielivu alebo v jeho blízkosti.
- Veta v kapitole opravená podľa toho, s novou citáciou `@uscg1964msq`. Znenie správy je overené v dvoch prepisoch, originál sa stiahnuť nepodarilo.
- Kap. 34: zvyšné body bez prameňa nechávame podľa autora tak.
