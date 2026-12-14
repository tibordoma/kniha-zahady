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

## Výklad (pracovný, potvrdí ho až krok 3)

Skoky, ktoré autor cíti, sú pravdepodobne **vnútri odsekov**: jeden odsek nesie tvrdenie, protitvrdenie, výhradu k nemu a ešte odbočku. Príklad z kap. 38, podkapitola o Rochestri: komisie nič nenašli → ale zapísali vetu o oddelených sestrách → zástancovia však mohli namietnuť… → komisie hľadali prístroj, lekár počúval pľúca → na kĺby nepomyslel nikto. K tomu odseky, ktoré na konci odbočia (petícia v Senáte za pokusom lekárov z Buffala), a výhrady vložené do toku („Podmore k tomu poctivo dodal…“, „Pri Doylovi to celkom nesedí…“). Je možné, že ide o vedľajší účinok dôkladných kontrol férovosti: každé tvrdenie dostalo protiváhu priamo vo vete.

Merania sú len náhradné ukazovatele (počítanie spojok je hrubé). Či sa nemýlia, rozhodne slepé čítanie (krok 3) a autorova slepá kontrola (krok 4).
