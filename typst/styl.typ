#import "@preview/bookly:5.3.1": *
#import "@preview/bookly:5.3.1": minitoc as bookly-minitoc
#import "@preview/hydra:0.6.3": hydra

// Obsah kapitoly sa nesmie rozdeliť na dve strany.
#let minitoc = block(breakable: false, width: 100%, bookly-minitoc)

// =====================================================================
//  ŠTÝL KNIHY „Na stope neznáma“
//  Rámčeky, spis prípadu, verdikt, karty tvorov a osobností, odkazy
//  na videá a slovenská typografia.
// =====================================================================

// ---------------------------------------------------------------------
// Farby, ktoré nie sú súčasťou palety bookly (tá je v main.typ).
// Slivková farba palety sa v rámčekoch, kartách a verdikte berie
// priamo z palety, takže pri zmene palety sa prefarbia samy.
// ---------------------------------------------------------------------
#let farba-pojmu = rgb("#7A6230")      // tmavá mosadz (ako svietnik) -- pojmy, nápisy na kartách
#let farba-zhrnutia = rgb("#341E35")   // tmavá slivka -- zhrnutie (ako záhlavie strán)
#let farba-osobnosti = rgb("#0F9D6B")  // zelená -- portréty osobností
#let farba-zamyslenia = rgb("#7B5EA7") // fialová -- otázky na zamyslenie

// ---------------------------------------------------------------------
// Slovenské popisy obrázkov a tabuliek.
// Používa sa ako `#show: popisy-sk` -- v main.typ a znova v každom
// súbore, kde je `#show: chapter-nonum` (ten si popisy prepíše späť
// na "Figure").
// ---------------------------------------------------------------------
#let popisy-sk(body) = {
  show figure.where(kind: image): set figure(supplement: [Obrázok])
  show figure.where(kind: table): set figure(supplement: [Tabuľka])
  // Popis menším písmom, označenie tučne vo farbe nadpisov, za ním medzera.
  show figure.caption: it => {
    set text(size: 0.9em)
    let cislo = context it.counter.display(it.numbering)
    // Značka v popise: podľa nej zoznamy obrázkov, máp a tabuliek zistia
    // stranu, na ktorej je plávajúci obrázok naozaj vysádzaný (pozri
    // zoznamy-strany nižšie). Nesie počítadlo, kapitolu a číslo obrázka.
    [#context [#metadata((pocitadlo: it.counter, kapitola: counter(heading).get().at(0, default: 0), cislo: it.counter.get()))<popis-znacka>]#context text(weight: "bold", fill: states.colors.get().primary)[#it.supplement~#cislo]#h(0.6em)#it.body]
  }
  body
}

// ---------------------------------------------------------------------
// Zoznamy obrázkov, máp a tabuliek: číslo strany a odkaz sa berú zo
// značky v popise, nie z miesta, kde je obrázok ukotvený v texte.
// Pri `placement: auto` Typst inak uvádza stranu ukotvenia, ktorá
// sa často líši o jednu. Vzhľad položky je ako v téme modern
// (bookly/src/themes/modern.typ), označenie je bez bodky, rovnako ako
// pod obrázkom. Používa sa ako `#show: zoznamy-strany` v main.typ.
// ---------------------------------------------------------------------
#let zoznamy-strany(body) = {
  show outline.entry: it => if it.element.func() != figure { it } else {
    context {
      let colors = states.colors.get()
      // Značka s rovnakým počítadlom, kapitolou a číslom. Hľadanie podľa
      // poradia (prvá značka za obrázkom) nestačí: obrázok presunutý na
      // vrch tej istej strany je v poradí pred svojím ukotvením.
      let el = it.element
      let kap = counter(heading).at(el.location()).at(0, default: 0)
      let cislo = el.counter.at(el.location())
      let znacky = query(<popis-znacka>).filter(m => (m.value.pocitadlo == el.counter
        and m.value.kapitola == kap and m.value.cislo == cislo))
      let ciel = if znacky.len() > 0 { znacky.first().location() } else { el.location() }
      let vzor = ciel.page-numbering()
      let strana = if vzor == none { str(counter(page).at(ciel).first()) } else { numbering(vzor, ..counter(page).at(ciel)) }
      block(above: 1.25em, below: 0em)
      v(0.25em)
      link(ciel, [#text(it.prefix(), fill: colors.primary)#h(0.6em)#it.body() #box(width: 1fr, it.fill) #strana])
    }
  }
  body
}

// ---------------------------------------------------------------------
// Živé záhlavie ako v téme modern, ale na nepárnej strane bez
// podkapitoly (Obsah, Literatúra, Zdroje obrázkov, zoznamy) sa namiesto
// prázdneho miesta zobrazí názov nadpisu 1. úrovne. Strany, na ktorých
// sa začína kapitola alebo časť, ostávajú bez záhlavia.
// Používa sa ako `#show: zahlavie-stran` v main.typ.
// ---------------------------------------------------------------------
#let zahlavie-stran(body) = {
  let hlavicka = context {
    let colors = states.colors.get()
    set par(first-line-indent: 0em) if states.par-indent.get()
    show metadata.where(label: <bookly-title>): it => it.value.short
    show linebreak: none
    set text(style: "italic", fill: colors.header)
    let ciara(smer) = stack(dir: smer,
      line(length: 100% - 0.5em, stroke: 0.5pt + colors.primary),
      circle(fill: colors.primary, stroke: none, radius: 0.25em))
    let vpravo(head) = grid(columns: (1fr, auto), column-gutter: 0.5em, align: horizon,
      ciara(ltr), align(right)[#head])
    let strana = here().page()
    if calc.odd(strana) {
      let h1-tu = query(heading.where(level: 1)).any(h => h.location().page() == strana)
      let pred = query(heading.where(level: 1).before(here()))
      let ma-h2 = pred.len() == 0 or query(heading.where(level: 2).after(pred.last().location()))
        .any(h => h.location().page() <= strana)
      if h1-tu {
        none
      } else if ma-h2 {
        align(right)[#hydra(2, display: (_, it) => {
          let head = if it.numbering != none {
            numbering(it.numbering, ..counter(heading).at(it.location())) + " " + it.body
          } else { it.body }
          vpravo(head)
        })]
      } else {
        let h = pred.last()
        let head = if h.numbering != none {
          numbering(h.numbering, ..counter(heading).at(h.location())) + " " + h.body
        } else { h.body }
        align(right, vpravo(head))
      }
    } else {
      align(left)[#hydra(1, display: (_, it) => {
        let head = if it.numbering != none {
          counter(heading.where(level: 1)).display() + " " + it.body
        } else { it.body }
        grid(columns: (auto, 1fr), column-gutter: 0.5em, align: horizon,
          align(left)[#head], ciara(rtl))
      })]
    }
  }
  set page(header: hlavicka)
  body
}

// ---------------------------------------------------------------------
// Základný rámček s farebným pruhom vľavo.
//
// Rámček `ram` je postavený na `block(breakable: true)`, takže sa cez
// stranu zalomí korektne. Nadpis je „lepkavý“ (sticky), takže nikdy
// neostane sám na konci strany.
// ---------------------------------------------------------------------
#let ram(title: none, color: rgb("#3C8DC5"), body) = block(
  breakable: true,
  width: 100%,
  fill: color.lighten(93%),
  stroke: (left: 1.5pt + color),
  inset: (x: 1em, y: 0.9em),
  radius: (right: 3pt),
  {
    if title != none {
      block(below: 0.7em, sticky: true, text(size: 0.95em, weight: "bold", fill: color.darken(15%), title))
    }
    body
  },
)

// ---------------------------------------------------------------------
// Rámčeky s piktogramom (farby a ikony z bookly ostávajú).
// Téma modern pri týchto rámčekoch nadpis nezobrazuje, preto ho
// vkladáme tučne do prvého riadka obsahu. Dajú sa zalomiť cez stranu,
// no aj tak patria do nich krátke texty (zhruba do pol strany).
// ---------------------------------------------------------------------
#let ikonovy-box(nazov, icon: "info", color: rgb(29, 144, 208)) = body => custom-box(icon: icon, color: color)[
  #block(below: 0.6em, sticky: true, text(weight: "bold", fill: color.darken(20%), nazov))
  #body
]

// Zaujímavosť, ktorá spestrí výklad
#let vedeli-ste = ikonovy-box("Vedeli ste, že…?")

// Kam sa dá ísť pozrieť -- jazerá, hrady, múzeá, miesta udalostí
// (Loch Ness, Čachtice, Oravský hrad, Roswell, Stonehenge)
#let na-cestach = ikonovy-box("Na cestách", icon: "tip", color: rgb(0, 166, 81))

// Rozšírená predstava, ktorá nie je pravdivá, a ako to bolo naozaj
// (čarodejnice sa upaľovali najmä v stredoveku, Bermudy sú
// najnebezpečnejšie more sveta…)
#let mytus = ikonovy-box("Mýtus a skutočnosť", icon: "alert", color: orange)

// Ako fungoval podvrh, jav alebo technika -- fotografia víl, stopa
// v snehu, fatamorgána, odlesk v infrakamere -- krok za krokom,
// s číslami a schémou
#let ako-to-fungovalo = ikonovy-box("Ako to fungovalo?", icon: "tip", color: rgb("#4F6D7A"))

// Ako sa tvrdenie preverovalo -- DNA z vody, rádiouhlík, rozbor
// fotografie, výpočet polohy Venuše, archívne pramene
#let ako-to-funguje = ikonovy-box("Ako to funguje?", icon: "tip", color: rgb("#4F6D7A"))
#let ako-to-vieme = ikonovy-box("Ako to vieme?", icon: "report", color: eastern)

// Výzva pre čitateľa: tu sú stopy, čo by ste usúdili vy? Odpoveď
// prichádza v ďalšom texte, najneskôr do jednej až dvoch strán.
// Vzhľad question-box z bookly. Nie v každej kapitole.
#let co-by-ste-usudili = ikonovy-box("Čo by ste usúdili vy?", icon: "question", color: purple)

// Experimentálna archeológia (IV. časť): pokus, ktorým sa overilo,
// či sa niečo dalo urobiť dávnymi prostriedkami.
//   #skusili-to[Ťahanie saní po mokrom piesku (Amsterdam, 2014) ...]
#let skusili-to = ikonovy-box("Skúsili to", icon: "tip", color: rgb("#7A6230"))

// Krátka hádanka (rovnaký vzhľad, iný nadpis)
#let hadanka = ikonovy-box("Hádanka", icon: "question", color: purple)

// ---------------------------------------------------------------------
// Ukážky z prameňov (preklady: pozri predhovor).
//   #z-pramena[Malleus maleficarum (1486)][...]           -- dokument
//   #slovami-svedka[Kenneth Arnold, hlásenie letectvu (1947)][...]
// ---------------------------------------------------------------------
#let _ukazka(nadpis, zdroj, body) = custom-box(icon: "report", color: eastern)[
  #block(below: 0.6em, sticky: true, text(weight: "bold", fill: eastern.darken(20%), nadpis))
  #emph(body)
  #align(right, text(size: 0.9em)[-- #zdroj])
]
#let z-pramena(zdroj, body) = _ukazka("Z prameňa", zdroj, body)
#let slovami-svedka(zdroj, body) = _ukazka("Slovami svedka", zdroj, body)
// V. časť: vlastné slová obvinených (listy, výpovede pred súdom)
#let hlas-obvinenych(zdroj, body) = _ukazka("Hlas obvinených", zdroj, body)
// V. časť: súdobý kritik, ktorý už vo svojej dobe pochyboval
#let pochybovac = ikonovy-box("Pochybovač svojej doby", icon: "info", color: rgb("#2E7D6B"))

// ---------------------------------------------------------------------
// Film a skutočnosť, Kniha a skutočnosť -- čo z filmov a románov
// zodpovedá skutočnosti a čo nie. Rovnaký vzhľad ako rámčeky bookly,
// vlastné piktogramy (filmová klapka, otvorená kniha).
//   #film-box("Kladivo na čarodějnice (1970)")[...]
//   #kniha-box("Dan Brown: Da Vinciho kód")[...]
// ---------------------------------------------------------------------
#let farba-filmu = rgb("#A23B72")      // slivkovo-purpurová -- fikcia
#let _ikona(farba, cesty, sirka: 1.5em) = image(bytes(
  "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'>"
  + "<g fill='none' stroke='" + farba.to-hex() + "' stroke-width='1.4' stroke-linejoin='round' stroke-linecap='round'>"
  + cesty
  + "</g></svg>"), format: "svg", width: sirka)
#let _klapka(farba) = _ikona(farba,
  "<rect x='1.7' y='6.7' width='12.6' height='7.6' rx='1.2'/>"
  + "<path d='M1.6 5.3 L13.6 2.1 L14.2 4.2 L2.2 7.4 Z'/>"
  + "<path d='M5.1 4.4 L6.6 6.4 M9.0 3.3 L10.5 5.3'/>")
#let _kniha(farba) = _ikona(farba,
  "<path d='M8 4.2 C6.4 3.0 4.0 2.6 1.6 2.9 L1.6 12.9 C4.0 12.6 6.4 13.0 8 14.2 Z'/>"
  + "<path d='M8 4.2 C9.6 3.0 12.0 2.6 14.4 2.9 L14.4 12.9 C12.0 12.6 9.6 13.0 8 14.2'/>"
  + "<path d='M3.6 5.6 C4.7 5.5 5.7 5.7 6.4 6.1 M3.6 8.1 C4.7 8.0 5.7 8.2 6.4 8.6'/>")
#let _lupa(farba, sirka: 1.5em) = _ikona(farba,
  "<circle cx='6.6' cy='6.6' r='4.6'/>"
  + "<path d='M10.0 10.0 L14.3 14.3'/>"
  + "<path d='M4.3 5.2 C4.8 4.3 5.6 3.8 6.6 3.8'/>", sirka: sirka)
#let _fikcia-box(ikona, nadpis, body) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.75em,
  align: top + left,
  [#v(0.5em)#ikona],
  block(
    stroke: (left: 1.25pt + farba-filmu),
    fill: farba-filmu.lighten(90%),
    inset: 1em,
    width: 100%,
    breakable: true,
  )[
    #block(below: 0.6em, sticky: true, text(weight: "bold", fill: farba-filmu.darken(20%), nadpis))
    #body
  ],
)
#let film-box(film, body) = _fikcia-box(_klapka(farba-filmu), [Film a skutočnosť: #film], body)
#let kniha-box(kniha, body) = _fikcia-box(_kniha(farba-filmu), [Kniha a skutočnosť: #kniha], body)

// Tragédia alebo skutočný zlom (popravy v Saleme, smrť turistov
// v Ďatlovovom priesmyku) -- používať výnimočne
#let dolezite-box = ikonovy-box("Dôležité", icon: "stop", color: rgb("#E05252"))

// ---------------------------------------------------------------------
// Pojem -- vysvetlenie dôležitého pojmu (nečíslované).
//   #pojem-box("pareidólia")[...]
// ---------------------------------------------------------------------
#let pojem-box(nazov, body) = ram(title: "Pojem: " + nazov, color: farba-pojmu)[#body]

// Krátky portrét vedľajšej postavy: #osobnost("Harry Houdini (1874 – 1926)")[...]
#let osobnost(meno, body) = ram(title: "Osobnosť: " + meno, color: farba-osobnosti)[#body]

// Otázka na zamyslenie (bez číslovania a bez odpovedí v prílohe)
#let na-zamyslenie = ram.with(title: "Na zamyslenie", color: farba-zamyslenia)

// Prepojenie so Slovenskom (bosorky, mora, Čachtice, Orava) -- patrí
// skôr do bežného textu, rámček len výnimočne
#let u-nas(body) = context ram(title: "A u nás", color: states.colors.get().primary)[#body]

// Zhrnutie kapitoly
// Zhrnutie sa nedelí cez stranu, aby sa čítalo naraz.
#let zhrnutie(body) = block(breakable: false, width: 100%, ram(title: "Zhrnutie", color: farba-zhrnutia, body))

// ---------------------------------------------------------------------
// Odkaz na video (oficiálne videá námorníctva, dobový záznam). V PDF
// sa naň dá kliknúť, pod popisom je adresa pre tlačenú verziu.
// V tejto knihe len naozaj výnimočne, hlavne v časti o UFO.
//   #video("https://...")[Video GIMBAL, americké námorníctvo (2015)]
// ---------------------------------------------------------------------
#let _play(farba) = image(bytes(
  "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'>"
  + "<circle cx='8' cy='8' r='6.6' fill='none' stroke='" + farba.to-hex() + "' stroke-width='1.4'/>"
  + "<path d='M6.4 5.1 L11.2 8 L6.4 10.9 Z' fill='" + farba.to-hex() + "'/>"
  + "</svg>"), format: "svg", width: 1.5em)
#let video(url, popis) = context {
  let p = states.colors.get().primary
  block(breakable: false, width: 100%, above: 1.1em, below: 1.1em, grid(
    columns: (auto, 1fr),
    column-gutter: 0.75em,
    align: horizon + left,
    link(url, _play(p)),
    {
      set par(first-line-indent: 0pt, justify: false)
      text(size: 0.9em)[#text(weight: "bold", fill: p)[Video:] #link(url, popis)]
      linebreak()
      text(size: 0.72em, fill: p.lighten(35%), font: "DejaVu Sans Mono", url)
    },
  ))
}

// ---------------------------------------------------------------------
// Mapy -- samostatný druh obrázka s vlastným číslovaním (Mapa 3.1)
// a vlastným zoznamom na konci knihy (miesta pozorovaní, procesy
// s čarodejnicami, Bermudský trojuholník).
//   #mapa(image("../obrazky/ch04/04-01-loch-ness.svg"),
//         [Jazero Loch Ness a miesta známych pozorovaní]) <map:loch-ness>
// ---------------------------------------------------------------------
#let mapa(obrazok, popis, ..args) = figure(
  obrazok,
  kind: "mapa",
  supplement: [Mapa],
  caption: popis,
  gap: 1.5em,
  ..args,
)

// Dva (alebo viac) obrázkov vedľa seba so spoločným popisom -- subfigure
// z bookly so slovenským označením „Obrázok“. Hodí sa na porovnania:
// opis svedkov a skutočnosť, originál a podvrh, snímka z roku 1976 a 2001.
#let obrazky-vedla = subfigure.with(
  supplement: [Obrázok],
  // Označenia (a), (b) pod jednotlivými obrázkami rovnako veľké ako popisy.
  show-sub: it => {
    set figure.caption(position: bottom)
    show figure.caption: set text(size: 0.9em)
    it
  },
)

#let zoznam-map = outline(title: [Zoznam máp], target: figure.where(kind: "mapa"))

// ---------------------------------------------------------------------
// Číslovanie máp v tvare <kapitola>.<poradie> + reset na
// začiatku každej kapitoly. Používa sa ako `#show: cislovanie-styl`.
// ---------------------------------------------------------------------
#let cislovanie-styl(body) = {
  let cislo = n => numbering("1.1", counter(heading).get().first(), n)
  show figure.where(kind: "mapa"): set figure(numbering: cislo)
  show heading.where(level: 1): it => {
    counter(figure.where(kind: "mapa")).update(0)
    it
  }
  body
}

// ---------------------------------------------------------------------
// Úvodná scéna kapitoly -- krátky príbeh pred prvou podkapitolou
// (často noc pozorovania alebo chvíľa objavu). Sadzá sa kurzívou
// s jemnou čiarou vľavo, aby sa odlíšila od výkladu.
// ---------------------------------------------------------------------
#let uvodna-scena(body) = context block(
  width: 100%,
  inset: (left: 1.2em, y: 0.3em),
  stroke: (left: 0.75pt + states.colors.get().primary),
  below: 1.6em,
  text(style: "italic", body),
)

// ---------------------------------------------------------------------
// Jednopísmenové predložky a spojky (v, z, s, k, a, i, o, u) nesmú podľa
// slovenských typografických zvyklostí zostať na konci riadka. Toto
// pravidlo za ne automaticky vkladá nezalomiteľnú medzeru.
// ---------------------------------------------------------------------
#let predlozky-sk(body) = {
  show regex("\\b[aiksvzouAIKSVZOU] "): it => it.text.slice(0, 1) + "\u{00A0}"
  // Radová číslovka (19. storočie, 7. novembra) sa nesmie oddeliť od
  // nasledujúceho slova na koniec riadka.
  show regex("\\d+\\. "): it => it.text.trim() + "\u{00A0}"
  // Skratka strany (s. 251, S. 32) sa nesmie oddeliť od čísla.
  show regex("\\b[sS]\\. \\d"): it => it.text.replace(" ", "\u{00A0}")
  // Rozsah rokov (1971 – 1972, aj 1953~–~1955) sa nesmie rozdeliť na konci
  // riadka. Za pomlčkou nestačí nezlomiteľná medzera (pomlčka dovoľuje
  // zlom za sebou), preto sa za ňu vkladá aj Word Joiner (U+2060).
  show regex("\\d[ \u{00A0}]–[ \u{00A0}]\\d"): it => {
    let t = it.text.clusters()
    t.first() + "\u{00A0}–\u{2060}\u{00A0}" + t.last()
  }
  // Označenie licencie (CC BY-SA 4.0) sa nesmie rozdeliť na konci riadka.
  show regex("CC[ \u{00A0}]BY(-NC)?(-ND)?(-SA)?[ \u{00A0}]\d\.\d"): it => box(it)
  // Delenie slov: pri niekoľkých slovách delí Typst slovo nesprávne
  // (cez predponu alebo v cudzom mene). Tie sa delia len na vyznačených
  // miestach (mäkký spojovník), cudzie mená sa nedelia vôbec.
  let delenie = (
    "najpresvedčivejšie": "naj-pre-svedči-vej-šie",
    "Nepotrebuje": "Ne-po-tre-bu-je", "nepotrebuje": "ne-po-tre-bu-je",
    "nevysvetlené": "ne-vy-svet-le-né", "nevysvetlených": "ne-vy-svet-le-ných",
    "samovraždu": "samo-vraž-du", "samovražda": "samo-vraž-da", "samovraždy": "samo-vraž-dy",
    "neposlušnosti": "ne-po-sluš-nos-ti", "zaostávať": "za-o-stá-vať",
    "prostriedok": "pro-strie-dok", "nezakrýva": "ne-za-krý-va",
    "rádiouhlíkovou": "rá-dio-uhlí-ko-vou", "rádiouhlíkové": "rá-dio-uhlí-ko-vé",
    "rádiouhlíkového": "rá-dio-uhlí-ko-vé-ho",
    "lalokoplutvá": "la-lo-ko-plut-vá", "zjazvenú": "zja-zve-nú",
    "precestoval": "pre-ces-to-val", "odcestoval": "od-ces-to-val", "pricestoval": "pri-ces-to-val",
    "prelistovať": "pre-lis-to-vať", "pozostalých": "po-zo-sta-lých", "pozostalí": "po-zo-sta-lí",
  )
  show regex("\\b(" + delenie.keys().join("|") + ")\\b"): it => text(hyphenate: false,
    delenie.at(it.text).replace("-", "\u{00AD}"))
  show regex("\\b(Báthory|Cheshir|Kathleen|Gauthreaux|Inconstant|Shakespear|Zeiler|Descadeillas|Antoinett|Roswell|Dahl|Lindqvist|Antarkt)\\w*"): it => text(hyphenate: false, it.text)
  body
}

// =====================================================================
//  KARTY -- „občiansky preukaz“ hlavnej postavy kapitoly: prípadu,
//  tvora alebo osobnosti. Všetky údaje sú nepovinné, vypíšu sa len
//  zadané. Obrázok je napravo, nepovinný text na konci pod údajmi.
//  Používať len pre hlavné postavy kapitoly.
// =====================================================================
#let karta(meno, druh: "Karta", polia: (), obrazok: none, telo: none, ikona: false) = context {
  let p = states.colors.get().primary
  let polia = polia.filter(pole => pole.at(1) != none)
  let udaje = grid(
    columns: (auto, 1fr),
    column-gutter: 0.9em,
    row-gutter: 0.6em,
    ..polia.map(((nazov, hodnota)) => (
      text(size: 0.8em, weight: "bold", fill: p.darken(10%), nazov),
      text(size: 0.88em, hodnota),
    )).flatten(),
  )
  block(breakable: false, width: 100%, above: 1.4em, below: 1.4em,
    stroke: 0.8pt + p, radius: 4pt, clip: true, {
    set par(first-line-indent: 0pt, justify: false)
    block(width: 100%, fill: p, inset: (x: 1em, y: 0.6em), below: 0pt, grid(
      columns: (1fr, auto),
      align: (left + horizon, right + horizon),
      text(fill: white, weight: "bold", size: 1.08em, meno),
      {
        if ikona { box(baseline: 20%, _lupa(farba-pojmu.lighten(45%), sirka: 1.1em)) + h(0.4em) }
        text(fill: farba-pojmu.lighten(45%), size: 0.68em, weight: "bold", tracking: 0.1em, upper(druh))
      },
    ))
    block(width: 100%, fill: p.lighten(94%), inset: (x: 1em, y: 0.9em), below: 0pt, {
      if obrazok == none { udaje } else {
        grid(columns: (1.1fr, 1fr), column-gutter: 1.2em, align: (top, horizon), udaje, obrazok)
      }
      if telo != none {
        v(0.4em)
        line(length: 100%, stroke: 0.4pt + p.lighten(50%))
        v(0.2em)
        set par(justify: true)
        text(size: 0.92em, telo)
      }
    })
  })
}
#let _telo(args) = if args.pos().len() > 0 { args.pos().first() } else { none }

// Spis prípadu -- na začiatku kapitoly (po úvodnej scéne) zhrnie, čo sa
// tvrdí: kde, kedy, kto a na základe čoho. Verdikt sem nepatrí, ten
// príde na konci kapitoly (#verdikt). Nie v každej kapitole.
//   #spis-pripadu(
//     [Kardiffský obor],
//     kde: [Cardiff pri Syracuse, štát New York],
//     kedy: [16. októbra 1869],
//     svedkovia: [robotníci, ktorí kopali studňu],
//     tvrdenie: [skamenený obor z biblických čias],
//     dokazy: [samotná socha],
//     obrazok: image("../obrazky/..."),
//   )[Voľný text.]
#let spis-pripadu(meno, kde: none, kedy: none, svedkovia: none, tvrdenie: none,
  dokazy: none, obrazok: none, ..telo) = karta(
  meno, druh: "Spis prípadu", ikona: true, obrazok: obrazok, telo: _telo(telo), polia: (
    ("Kde", kde), ("Kedy", kedy), ("Svedkovia", svedkovia),
    ("Tvrdenie", tvrdenie), ("Dôkazy", dokazy),
  ))

// Spis nálezu -- IV. časť (dávne stavby a predmety). Svedkami sú
// tu kamene, nástroje a texty, nie ľudia.
//   #spis-nalezu([Veľká pyramída v Gíze], co: [...], kde: [...],
//     vek: [...], vyklad: [...], alternativa: [...], povod: [...])
#let spis-nalezu(meno, co: none, kde: none, vek: none, vyklad: none,
  alternativa: none, povod: none, obrazok: none, ..telo) = karta(
  meno, druh: "Spis nálezu", ikona: true, obrazok: obrazok, telo: _telo(telo), polia: (
    ("Čo", co), ("Kde", kde), ("Vek", vek), ("Pôvod", povod),
    ("Výklad odborníkov", vyklad), ("Alternatívny výklad", alternativa),
  ))

// Spis obvinenia -- V. časť (čarodejnice, upíri, kliatby). Svedkom je
// súd a jeho „dôkazy“; rozsudok je dobový, nie verdikt knihy.
//   #spis-obvinenia([Johannes Junius], obvineni: [...], obvinenie: [...],
//     kde: [...], kedy: [...], dokazy: [...], rozsudok: [...])
#let spis-obvinenia(meno, obvineni: none, obvinenie: none, kde: none, kedy: none,
  dokazy: none, rozsudok: none, obrazok: none, ..telo) = karta(
  meno, druh: "Spis obvinenia", ikona: true, obrazok: obrazok, telo: _telo(telo), polia: (
    ("Obvinení", obvineni), ("Obvinenie", obvinenie), ("Kde", kde), ("Kedy", kedy),
    ("Čím sa to „dokazovalo“", dokazy), ("Rozsudok", rozsudok),
  ))

// Spis legendy -- VI. časť (tajné spolky a vyrobené záhady): čo tvrdí
// legenda, aké skutočné jadro za ňou je, kedy sa prvý raz objavila,
// kto ju šíril a na čom stojí.
//   #spis-legendy([Templári], legenda: [...], jadro: [...], prvy-vyskyt: [...],
//     sirili: [...], opora: [...])
#let spis-legendy(meno, legenda: none, jadro: none, prvy-vyskyt: none, sirili: none,
  opora: none, obrazok: none, ..telo) = karta(
  meno, druh: "Spis legendy", ikona: true, obrazok: obrazok, telo: _telo(telo), polia: (
    ("Legenda", legenda), ("Skutočné jadro", jadro), ("Prvý doložený výskyt", prvy-vyskyt),
    ("Kto ju šíril", sirili), ("Na čom stojí", opora),
  ))

// Spis udalosti -- VII. časť (záhadné miesta a udalosti): čo sa naozaj
// stalo, kde a kedy, aké boli obete, čo uzavrelo úradné vyšetrovanie
// a čo sa o udalosti rozpráva. Verdikt knihy príde na konci kapitoly.
//   #spis-udalosti([Let 19], kde-kedy: [...], overene: [...], obete: [...],
//     zaver: [...], rozprava: [...])
#let spis-udalosti(meno, kde-kedy: none, overene: none, obete: none, zaver: none,
  rozprava: none, obrazok: none, ..telo) = karta(
  meno, druh: "Spis udalosti", ikona: true, obrazok: obrazok, telo: _telo(telo), polia: (
    ("Kde a kedy", kde-kedy), ("Čo je overené", overene), ("Obete", obete),
    ("Úradný záver", zaver), ("Čo sa rozpráva", rozprava),
  ))

// Spis skúšky -- VIII. časť (duchovia a myseľ): čo sa tvrdí, kto to tvrdí,
// kde a kedy, ako sa tvrdenie overovalo a kto ho overoval. Výsledok
// skúšky karta neprezrádza, ten príde vo verdikte na konci kapitoly.
//   #spis-skusky([Sestry Foxové], tvrdenie: [...], kto: [...], kde-kedy: [...],
//     overovanie: [...], overovatel: [...])
#let spis-skusky(meno, tvrdenie: none, kto: none, kde-kedy: none, overovanie: none,
  overovatel: none, obrazok: none, ..telo) = karta(
  meno, druh: "Spis skúšky", ikona: true, obrazok: obrazok, telo: _telo(telo), polia: (
    ("Čo sa tvrdí", tvrdenie), ("Kto to tvrdí", kto), ("Kde a kedy", kde-kedy),
    ("Ako sa to overovalo", overovanie), ("Kto overoval", overovatel),
  ))

// Rámčeky VIII. časti: ako médiá a „duchovia“ robili svoje triky
// a čo sa pri tom deje v hlave svedkov (psychológia vnímania a pamäti).
#let ako-sa-robi-trik = ikonovy-box("Ako sa robí trik", icon: "tip", color: rgb("#8B4A62"))
#let co-sa-deje-v-hlave = ikonovy-box("Čo sa deje v hlave", icon: "info", color: rgb("#5B6FA8"))

// Karta tvora -- kryptozoológia aj skutočné objavy (yeti, čupakabra,
// kalmár veľký, okapi). Pole „Status“ hovorí, čo z tvora zostalo
// po preverení: legenda, omyl, podvrh, alebo skutočný živočích.
//   #karta-tvora([Kalmár veľký], vedecke-meno: [_Architeuthis dux_], ...)
#let karta-tvora(meno, vedecke-meno: none, ine-mena: none, kde: none, prve-spravy: none,
  opis: none, velkost: none, dokazy: none, status: none, obrazok: none, ..telo) = karta(
  meno, druh: "Karta tvora", obrazok: obrazok, telo: _telo(telo), polia: (
    ("Vedecké meno", vedecke-meno), ("Iné mená", ine-mena), ("Kde", kde),
    ("Prvé správy", prve-spravy), ("Opis", opis), ("Veľkosť", velkost),
    ("Dôkazy", dokazy), ("Status", status),
  ))

// Karta hlavnej postavy kapitoly (Conan Doyle, Hynek, Alžbeta
// Báthoryová…). Vedľajšie postavy majú rámček #osobnost.
//   #karta-osobnosti([Arthur Conan Doyle], zil: [...], ...)[Voľný text.]
#let karta-osobnosti(meno, zil: none, posobil: none, povolanie: none, uloha: none,
  diela: none, obrazok: none, zena: false, ..telo) = karta(
  meno, druh: "Karta osobnosti", obrazok: obrazok, telo: _telo(telo), polia: (
    (if zena { "Žila" } else { "Žil" }, zil),
    (if zena { "Pôsobila" } else { "Pôsobil" }, posobil), ("Povolanie", povolanie),
    ("Úloha v príbehu", uloha), ("Hlavné diela", diela),
  ))

// ---------------------------------------------------------------------
// Verdikt -- záver vyšetrovania na konci kapitoly, pred rámčekmi
// Na zamyslenie a Zhrnutie. Prvý argument je krátke označenie:
// „podvrh“, „omyl“, „vysvetlené“, „čiastočne vysvetlené“,
// „nevysvetlené -- chýbajú údaje“, „skutočný objav“. Nasleduje
// jedna-dve vety zdôvodnenia. Nie v každej kapitole -- pri
// čarodejniciach či templároch by verdikt nedával zmysel.
//   #verdikt[podvrh][Sochu dal vytesať ...]
// ---------------------------------------------------------------------
#let verdikt(stav, body) = context {
  let p = states.colors.get().primary
  block(breakable: false, width: 100%, above: 1.5em, below: 1.5em,
    stroke: (top: 0.8pt + p, bottom: 0.8pt + p), inset: (x: 0.3em, y: 0.85em), {
    set par(first-line-indent: 0pt, justify: true)
    grid(
      columns: (auto, 1fr),
      column-gutter: 0.9em,
      align: (top, top),
      _lupa(p, sirka: 1.9em),
      {
        text(size: 0.72em, weight: "bold", tracking: 0.12em, fill: p, upper[Verdikt])
        h(0.7em)
        box(fill: p, inset: (x: 0.6em, y: 0.28em), radius: 2pt,
          text(fill: white, weight: "bold", size: 0.85em, stav))
        v(0.45em)
        text(size: 0.95em, body)
      },
    )
  })
}

// =====================================================================
//  TABUĽKA v štýle knihy -- hlavička vo farbe palety, prvý stĺpec
//  jemne podfarbený. Vkladá sa do #figure(..., caption: [...]).
//    #tabulka((auto, 1fr), ([Rok], [Udalosť]), [1933], [...], ...)
// =====================================================================
#let tabulka(stlpce, hlavicka, ..bunky) = context {
  let p = states.colors.get().primary
  set text(size: 0.88em)
  set par(justify: false, first-line-indent: 0pt)
  table(
    columns: stlpce,
    inset: (x: 6pt, y: 5pt),
    align: left + top,
    stroke: (x, y) => (bottom: 0.4pt + p.lighten(60%)),
    fill: (x, y) => if y == 0 { p } else if x == 0 { p.lighten(92%) },
    table.header(..hlavicka.map(t => text(fill: white, weight: "bold", t))),
    ..bunky,
  )
}

// ---------------------------------------------------------------------
// Verzia knihy: osobná (predvolená, s fotografiami, ktoré sú chránené
// autorským právom) alebo webová (chránené fotografie nahradí schéma
// či AI ilustrácia). Webová verzia sa preloží s parametrom:
//   typst compile --input verzia=web main.typ kniha-web.pdf
// V Pythone: typst.compile(..., sys_inputs={"verzia": "web"})
//   #podla-verzie(osobna, web) vráti obsah podľa zvolenej verzie.
// ---------------------------------------------------------------------
// Prepínač je v main.typ (#nastav-verziu("osobna") alebo "web"), takže
// funguje aj vo webovej aplikácii typst.app. Ak sa pri preklade zadá
// --input verzia=…, má prednosť pred prepínačom.
#let verzia-knihy = state("verzia-knihy", "osobna")
#let nastav-verziu(v) = verzia-knihy.update(sys.inputs.at("verzia", default: v))
#let podla-verzie(osobna, web) = context {
  if verzia-knihy.get() == "web" { web } else { osobna }
}

// ---------------------------------------------------------------------
// Nadpis kapitoly (banner s oválom) ako v téme modern z bookly 5.3.1,
// s dvoma rozdielmi:
// - ovál s názvom smie byť široký ako celý text. V bookly 5.3 je
//   obmedzený na 80 % šírky, takže sa aj krátke názvy lámali na dva či
//   tri riadky. Dlhé názvy zalamuje za dvojbodkou pravidlo v main.typ.
// - text kapitoly sa posunie nižšie, len keď má názov viac ako dva
//   riadky (inak by sa prekrýval s úvodnou scénou, napr. v kap. 10).
//   Dvojriadkové názvy sa do bannera zmestia ako v bookly 5.1.
// Kód vychádza z bookly/src/themes/modern.typ (5.3.1, licencia MIT).
// Pri ďalšej aktualizácii bookly ho treba porovnať s novou témou.
// Používa sa ako `#show: nadpis-kapitoly` v main.typ hneď za bookly.
// ---------------------------------------------------------------------
#let nadpis-kapitoly(body) = {
  show heading.where(level: 1): it => context {
    // Kapitola na pravej strane (v bookly to robí headings-on-odd-page,
    // ktoré by sa týmto pravidlom obišlo)
    if states.open-right-chapter.get() {
      set page(header: none, footer: none)
      pagebreak(to: "odd")
    } else {
      pagebreak(weak: true)
    }
    reset-counters

    let colors = states.colors.get()
    let type-chapter = if states.isappendix.get() {states.localization.get().appendix} else {states.localization.get().chapter}
    let right-margin = marginalia.get-right()
    let dxc = -right-margin.far

    let pill-outset = 0.9em
    let pill-max-width = 100%
    let pill-h1 = measure(text(size: 1.5em)[#it.body]).height
    let pill-h2 = measure(text(size: 1.5em)[Ag \ Ag]).height
    let chapter-pill = box(outset: pill-outset, radius: pill-h1 / 2 + pill-outset, stroke: none, fill: colors.primary)[
      #set par(justify: false)
      #set align(right)
      #text(size: 1.5em, fill: white)[#it.body]
    ]
    let placed-pill(dy) = place(top + right, dy: dy)[
      #show: show-if(states.tufte.get(), it => {
        show: wideblock.with(side: "both")
        it
      })
      #block(width: pill-max-width, align(right, chapter-pill))
    ]
    // Miesto navyše len pre tretí a ďalší riadok názvu
    // (blok bez vlastných medzier, inak by posunul text pod nadpisom nižšie)
    let pill-extra = block(above: 0pt, below: 0pt, layout(size => {
      let h = measure(block(width: pill-max-width * size.width, align(right, chapter-pill))).height
      v(calc.max(0pt, h - pill-h2))
    }))

    if it.numbering != none {
      place(top, dx: dxc, dy: -11%)[
        #show: wideblock.with(side: "both")
        #rect(fill: gradient.linear(colors.primary, colors.primary.transparentize(65%), dir: ltr), width: 114%, height: 35%)
      ]
      place(top, dy: 10%)[
        #show: show-if(states.tufte.get(), it => {
          show: wideblock.with(side: "both")
          it
        })
        #text(size: 2.5em, fill: white)[#type-chapter #counter(heading).display(states.num-heading.get())]
      ]
      placed-pill(24% - pill-h1 / 2)
      v(15em)
      pill-extra
    } else {
      place(top, dx: dxc, dy: -11%)[
        #show: wideblock.with(side: "both")
        #rect(fill: gradient.linear(colors.primary, colors.primary.transparentize(65%), dir: ltr), width: 114%, height: 10%)
      ]
      placed-pill(-1% - pill-h1 / 2)
      // Nečíslované nadpisy (Obsah, Literatúra, zoznamy) sú jednoriadkové,
      // miesto navyše nepotrebujú (inak by sa obsah posunul nižšie).
      v(3em)
    }
  }
  body
}
