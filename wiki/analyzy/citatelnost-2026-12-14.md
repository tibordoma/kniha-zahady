# Čitateľnosť kapitol – meranie 2026-12-14

**Podnet:** autor pri čítaní narazil na kapitolu o spiritistoch (38) a dojem mal taký, že je „neskutočne ťažko čitateľná, sú tam skoky, nedržia sa myšlienky“. Podobný dojem mal aj z kap. 37 (bludičky) a 36 (Mary Celeste, „ešte ako tak, ale prekombinované“). Za dobré kapitoly považuje etalón (1, 2), čupakabru (6) a svetlá na oblohe (14).

**Metóda (lacné kroky 1 a 2 z plánu):** strojové merania na výkladovom texte všetkých kapitol (bez rámčekov) a nadväznosť odsekov cez vektory významu (multilingual-e5-base). Skripty sú v `nastroje/citatelnost/`.

![graf](citatelnost-2026-12-14.png)

## Čo meranie ukázalo

Kap. 36 – 42 (zhruba od 35) sa od zvyšku knihy líšia v troch veciach:
- **Dlhšie odseky.** V dobrých kapitolách je priemer 74 – 98 slov, v kap. 1 – 29 zväčša 80 – 100. Od kap. 30 dĺžka rastie: v kap. 36 – 42 je 105 – 149 slov (38: 128, 39b: 138, 40: 149).
- **Kľukaté odseky**, v ktorých sa myšlienka otočí trikrát a viac (aspoň tri vety s „však / ale / no / hoci / pritom …“). V dobrých kapitolách ich je 0 – 10 %, v kap. 35, 37 – 39 a 41 je to 14 – 18 %.
- **Dlhé kapitoly s veľkým obsadením.** Kap. 38, 39b a 40 majú 5 000 – 5 800 slov výkladu, teda takmer dvakrát toľko ako kap. 14, a 140 – 190 rôznych mien a miest.

Mierne pribúda aj dĺžka viet (16 – 17 slov oproti 14 – 15) a pripisovanie zdrojom vo vete („vraj“, „podľa“, „dodal“), najviac v kap. 40 a 41.

## Čo meranie nepotvrdilo

- **Skoky medzi odsekmi.** Podľa vektorov významu nadväzujú odseky v kap. 36 – 42 rovnako dobre alebo lepšie ako v dobrých kapitolách. Téma medzi odsekmi neskáče.
- **Preťaženie faktami vo vete** (čísla, roky, mená na vetu) ani **skoky v čase.** V tom sú najvyššie kap. 21 – 31, nie záver knihy.

## Výklad z krokov 1 a 2 (pracovný)

Skoky, ktoré autor cíti, sú pravdepodobne **vnútri odsekov**: jeden odsek nesie tvrdenie, protitvrdenie, výhradu k nemu a ešte odbočku. Príklad z kap. 38, podkapitola o Rochestri: komisie nič nenašli → ale zapísali vetu o oddelených sestrách → zástancovia však mohli namietnuť… → komisie hľadali prístroj, lekár počúval pľúca → na kĺby nepomyslel nikto. K tomu odseky, ktoré na konci odbočia (petícia v Senáte za pokusom lekárov z Buffala), a výhrady vložené do toku („Podmore k tomu poctivo dodal…“, „Pri Doylovi to celkom nesedí…“). Je možné, že ide o vedľajší účinok dôkladných kontrol férovosti: každé tvrdenie dostalo protiváhu priamo vo vete.

Merania sú len náhradné ukazovatele (počítanie spojok je hrubé). Či sa nemýlia, rozhodne slepé čítanie (krok 3) a autorova slepá kontrola (krok 4).

## Krok 3: slepé čítanie (2026-12-14)

**Metóda:**
- **Párové porovnania:** päť nezávislých čitateľov (agenti v úlohe vzdelaného laika) porovnalo spolu 99 dvojíc úsekov. Išlo o 40 úsekov z 20 kapitol, dva z vnútra každej kapitoly, s dĺžkou 200 – 650 slov, bez názvov a čísel kapitol.
- **Anotácia odsekov:** dvaja ďalší čitatelia hodnotili odsek po odseku celé kap. 38 a 14 a celé kap. 37, 36 a 2. Kapitoly dostali bez názvov a v zamiešanom poradí.
- **Zaslepenie:** čitatelia nevedeli, ktoré kapitoly autor považuje za dobré či ťažké.
- **Poradie:** z porovnaní sa vypočítalo poradie Bradley–Terry s 80 % bootstrapovým intervalom.
- Skripty `useky.py`, `vyhodnot3.py`, `graf3.py` sú v `nastroje/citatelnost/`.

![poradie](citatelnost-2026-12-14-poradie.png)

**Výsledok:**
- Najťažšie sa čítajú **kap. 41, 40, 30, 39, 42 a 39b**. Intervaly kap. 41, 40, 30 a 39 sú celé v zápornom pásme.
- **Kap. 38** vychádza v porovnaniach priemerne, v anotácii horšie ako kap. 14. Plynulosť odsekov je 4,0 oproti 4,47.
- **Kap. 37** je pod kap. 2 (3,72 oproti 4,23). **Kap. 36** sa číta dobre (3,91), čo sedí s autorovým „ešte ako tak“.
- Dobré kapitoly 14, 2 a 1 sú na vrchu poradia. Kap. 6 je v strede, ale jej úseky boli krátke (200 – 270 slov), takže výsledok je menej istý.

**Prečo čitatelia strácali niť** (dôvody pri jasne horšom úseku, spolu):

| Dôvod | Počet |
|---|---|
| veľa mien | 36 |
| chýba prechod (napr. pokus či tvrdenie, ktoré text predpokladá, ale nepovedal) | 29 |
| výhrady a pripisovanie („podľa“, „vraj“, „X dodal“) | 27 |
| myšlienka sa otáča | 24 |
| dlhé odseky alebo vety | 22 |

**Typický vzorec v kap. 37 – 42:** spor dvoch strán sa rozpráva ako prestrelka v jednom odseku. Čitateľ musí sledovať, kto čo tvrdil, kto namietal a kto to neskôr opravil. Príklady:
- Leone a Teodorani v kap. 37,
- Coleman a Goldneyová v kap. 39,
- verzie zápisov Moberlyovej a Jourdainovej v kap. 41,
- Wanda, historik a obhajca v kap. 40,
- Price a Kress v kap. 42.

Čitatelia pritom kapitoly chválili za scény a pointy (Faradayova ručička, palec v pančuche, telegram „Nemôžem prísť“, listy Briggsovcov). Problém nie je v obsahu, ale v tom, ako husto sa doň vkladajú protiváhy.

**Výhrady k metóde:**
- Úvodná scéna bola zo vstupu odstránená. Sťažnosti, že osoby nie sú predstavené (Foxovci v kap. 38, Dei Gratia v kap. 36, sedliaci v kap. 2), sú preto čiastočne umelé. Týkali sa však aj kontrolnej kap. 2.
- V dvoch úsekoch z kap. 30 ostali odkazy na strany v hranatých zátvorkách. V tlači sú tam tiež, ako číslo prameňa so stranou, ale v ostatných úsekoch boli odkazy odstránené úplne.
- Čitatelia sú jazykové modely, nie ľudia. Ich zhoda s autorovým dojmom je však vysoká.

## Krok 4: autorov slepý test (2026-12-14)

Autor dostal 8 dvojíc krátkych úsekov (asi 180 slov) bez označenia kapitol (`slepy-test-citatelnosti.html`, kľúč v `slepy-test-citatelnosti-kluc.json`). Odpoveď: `1A 2= 3B 4= 5= 6= 7= 8A`.

| Dvojica | A | B | Autor | Agenti (dlhšie úseky z tej istej podkapitoly) |
|---|---|---|---|---|
| 1 | 14 | 38 | 14 | 14 jasne lepšia |
| 2 | 36 | 26 | rovnako | 36 mierne lepšia |
| 3 | 41 | 14 | 14 | 14 jasne lepšia |
| 4 | 2 | 40 | rovnako | 2 jasne lepšia |
| 5 | 30 | 2 | rovnako | 2 jasne lepšia |
| 6 | 37 | 6 | rovnako | obe slabšie |
| 7 | 35 | 17 | rovnako | 17 lepšia |
| 8 | 1 | 39b | 1 | vyrovnané |

**Výsledok:**
- Autor ani raz neuprednostnil úsek z konca knihy pred dobrou kapitolou. Všetky tri jeho jasné voľby padli na dobré kapitoly, zvyšok sú remízy.
- Krátke úseky boli väčšinou pokojne rozprávané fakty. Problémy, pri ktorých sa čitatelia strácali, sa ťahajú cez dva až štyri odseky a do krátkeho výrezu sa nezmestia.
- Pri ôsmich dvojiciach to nie je štatisticky silné, ale nič neprotirečí krokom 1 – 3.

## Záver analýzy

Autorov dojem sa potvrdil a nie je to (hlavne) únava z čítania. Text je na úrovni viet v poriadku. Ťažkosť sa hromadí na úrovni niekoľkých odsekov a celej kapitoly. Najviac sa to týka kap. 41, 40, 39, 42, 39b a 30, menej kap. 38 a 37. Príčiny:
- spory strán rozprávané ako prestrelka v jednom odseku,
- veľa mien,
- výhrady a pripisovanie vložené do toku,
- chýbajúce prechody,
- pri kap. 38, 39b a 40 aj takmer dvojnásobná dĺžka.

Úpravy majú meniť stavbu, nie vety. Pozri plán úprav v [[log]].
