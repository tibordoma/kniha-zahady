# Kap. 38 (Spiritisti) nanečisto: zoznam zmien

Návrh je v `navrhy/ch38-nanecisto.typ`. Na čítanie je `navrhy/ch38-nanecisto.pdf` so stranami kapitoly z celej knihy (v tlači kapitola 39). PDF sa necommituje. Originál `typst/kapitoly/ch38.typ` ostal nezmenený.

## Metóda: prestavať, nie prepísať

- Povolené sú len presuny viet, delenie odsekov a spojovacia formulácia bez nového faktu. Nijaký nový fakt, číslo, citát ani výklad.
- Výhrada ostáva, ale raz a na svojom mieste. Žiadne „vraj“, „podľa“ ani „mohli namietnuť“ nesmie zmiznúť ani sa posunúť tak, aby zmenilo istotu tvrdenia.
- Každý odsek, ktorý vznikol rozdelením, dostane tú istú citáciu ako pôvodný odsek.
- Kontroly:
  - strojové porovnanie citácií, čísel, citátov a mien;
  - nezávislý agent porovnal obe verzie a hľadal nové tvrdenia, posun istoty, stratené výhrady a zmenené väzby. Jeho prvá kontrola našla tri problémy (výklad biblického obratu, vypustené mená pri výhrade voči Houdinimu, odseky bez citácie) a niekoľko jemných posunov. Všetky sú opravené.

## Výsledok strojovej kontroly

- Citáty v úvodzovkách sú doslovne rovnaké.
- Všetky čísla sú rovnaké.
- Citácie ostali všetky. Pribudli len opakované citácie pri odsekoch, ktoré vznikli rozdelením (`@capron1850`, `@podmore1911`, `@crookes1874`, `@houdini1924`).
- 39 odsekov výkladu → 59.

## Čo sa zmenilo

| # | Miesto | Zmena |
|---|---|---|
| 1 | Úvod ôsmej časti | Jeden hustý odsek rozdelený na dva: čo sa v časti vracia / ktoré otázky budú znieť. |
| 2 | Hydesville → priznanie | Veta o veku dievčat presunutá k priznaniu z roku 1888, kde Kate hovorí, že začali „ako deti, príliš malé“. Predtým stála medzi susedom Bellom a „vypáleným krajom“. |
| 3 | Rochester | Dva odseky: čo komisie robili a čo si zapamätali zástancovia / stopa, ktorú zapísali (ticho pri oddelených sestrách a na skle), námietka zástancov, čo komisie hľadali a pointa o kĺboch. |
| 4 | Buffalo | Petícia v Senáte má vlastný odsek. |
| 5 | Home | Tri odseky: argument zástancov / pochybovači za jeho života / podmienky, za ktorých pracoval. |
| 6 | Katie King | Tri odseky: škandál a pozvanie / scéna v kabinete / zástancovia a detektív. |
| 7 | Sestry po rokoch | Dva odseky (Maggie a Kane / Leah a rozkol sestier). Pri prvej zmienke o Kate je „(doma Cathie)“ podľa popisu obrázka v tej istej kapitole. |
| 8 | Priznanie 1888 | List a vyhlásenie Kate / priznanie v _New York World_ v dvoch odsekoch. |
| 9 | Palladinová | Cambridge 1895 a Kolumbijská univerzita 1910 v dvoch odsekoch. |
| 10 | Doyle | Odsek o vojne a verejnom priznaní rozdelený na dva. |
| 11 | List lady Jean | Výhrady ostali v pôvodnom znení, Powell má vlastný odsek. |
| 12 | Hlasovanie o Margery | Najprv výsledok („Margery neuspela, no Houdini ju neusvedčil“), potom kto ako hlasoval. Meter v skrinke a Dudleyho odtlačky v samostatnom odseku. |
| 13 | Margery a Houdini | Prvá seansa / skrinka a meter v dvoch odsekoch. |
| 14 | Smrť Houdiniho | Smrť a pohreb / Doylova esej v dvoch odsekoch. |
| 15 | Rosabelle | Tri odseky: odkaz pri seanse / odhalenie z knihy a kľúč / dohra a sté výročie. |
| 16 | Prečo smútok verí | Dva odseky: Lodge / Houdiniho vysvetlenie a výnimka pri Doylovi. Záverečný odsek pred obrázkom rozdelený pred „Najlepšie kontroly sa nespoliehali…“. |
| 17 | Rochester | „Podľa Maggie, ako sa hovorilo Margarette“. Margaretta je v úvodnej scéne, v texte potom Maggie. Totožnosť je z popisu obrázka. |

## Čo sa nezmenilo

Úvodná scéna, karta skúšky, všetky rámčeky, obrázky, verdikt, most a záverečné rámčeky. Nijaká epizóda nebola vypustená. Dĺžka je rovnaká.

## Vysvetlené miesta (na pokyn autora, 2026-12-15)

Autor požiadal tri ťažké miesta stručne vysvetliť, netvrdiť nič navyše a k vysvetleniu nájsť prameň.

| Miesto | Vysvetlenie | Prameň |
|---|---|---|
| „aj Saul je medzi prorokmi“ | Doyle veril, že meno „Powell“ vložili Houdinimu do ruky duchovia. Výrok je biblický údiv Saulových známych, keď ho uvideli prorokovať (Prvá kniha Samuelova 10, 11 – 12). Aj pochybovač teda podľa Doyla písal ako médium. Doyle mu o pár dní napísal, že si svoje schopnosti iste ešte vyskúša. Doplnené aj to, že Houdini podľa vlastných slov napísal meno úplne vedome. | `@houdini1924`, s. 154 – 156 (Doylove slová a list z 20. 6. 1922), text v `raw/houdini1924.txt` |
| „takmer päťdesiat rokov, v skutočnosti tridsaťpäť“ | Hlavná námietka (matka nevedela po anglicky) ostala neprerušená. Oprava je presunutá na koniec odseku a je neutrálna („Údaj o päťdesiatich rokoch pritom nesedí: v Amerike žila tridsaťpäť rokov…“). Pramene nehovoria, že Houdini číslo zámerne zveličil. | nový prameň `@pbs-houdini` (časová os PBS *American Experience*), doplnený do `literatura.bib`, text v `raw/pbs-houdini-timeline.txt` |
| „Doložené sú len dve tvrdenia samotných sestier“ | Pred vetu doplnené, čo sa nimi dokladá: „Či a koľko za priznanie dostala, sa z prameňov presne nedozvieme.“ Formulácia nepredpokladá, že nejakú platbu dostala. | `@doyle1926`: list Kate zo 17. 11. 1888 („fifteen hundred dollars clear“) a rozhovor s Maggie z roku 1889 („five hundred and fifty dollars“), text v `raw/doyle1926.txt` |

Stránky prameňov: [[pramene/houdini1924]], [[pramene/doyle1926]], [[pramene/pbs-houdini]].

## Na rozhodnutie autora (nezmenené, lebo by to už bol zásah do obsahu)

- Kapitola ostáva dlhá. Ak by bola ešte ťažká, ďalším krokom by bolo vypustiť vedľajšie epizódy, napríklad petíciu v Senáte, dinosaury na večeri kúzelníkov alebo pohreb Maggie.
