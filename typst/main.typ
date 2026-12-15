#import "@preview/bookly:5.3.1": *
#import "sk-lokalizacia.typ": sk
#import "styl.typ": *

// ---- Farebná paleta (nočná slivka -- polnoc a sviečky) ----------------
#let paleta = (
  primary: rgb("#4E2F4F"),    // nadpisy kapitol, banner, hlavičky tabuliek, karty, verdikt
  secondary: rgb("#E3D8E3"),  // striedavé riadky tabuliek
  boxeq: rgb("#F5F0F5"),      // pozadie zvýraznených blokov
  header: rgb("#341E35"),     // živé záhlavie strán
)
// Mosadzná farba pojmov a nápisov na kartách je v styl.typ (farba-pojmu).
// -----------------------------------------------------------------------

// Dátum aktualizácie na titulnej strane: mesiac a rok, keď sa PDF vygenerovalo.
#let mesiace-lokal = ("januári", "februári", "marci", "apríli", "máji", "júni",
  "júli", "auguste", "septembri", "októbri", "novembri", "decembri")
#let dnes = datetime.today()
#let aktualizacia = "Aktualizované v " + mesiace-lokal.at(dnes.month() - 1) + " " + str(dnes.year())

#show: bookly.with(
  title: [Na stope neznáma],
  author: "Erik Kučera",
  theme: modern,
  lang: "sk",
  colors: paleta,
  fonts: (
    size: 11pt,
    body: "Lato",
    math: "Lete Sans Math",
  ),
  title-page: {
    set par(first-line-indent: 0pt, justify: false)
    set text(hyphenate: false)
    book-title-page(
      subtitle: [Záhady, legendy a ich vyšetrovanie],
      series: "Kryptozoológia · UFO · Archeológia · Dejiny",
      institution: "Osobná knižnica",
      edition: aktualizacia,
      cover: image("obrazky/obalka.jpg", width: 75%),
      version-usage: "Tento text je určený na osobné použitie.",
    )
  },
  config-options: (
    open-right: true,
    par-indent: true,
    part-numbering: "I",      // Časť I, II, III ...
  ),
)

// bookly 5.3 pozná len jazyky en, de, fr, es, it, pt, zh a pri inom jazyku
// prepne text na angličtinu (delenie slov, úvodzovky). Slovenčina sa preto
// nastavuje ešte raz tu, hneď za šablónou.
#set text(lang: "sk")

// Nadpis kapitoly s oválom na celú šírku textu (pozri styl.typ).
#show: nadpis-kapitoly

// ---- Verzia knihy -------------------------------------------------------
// "osobna" = s fotografiami, ktoré sú v EÚ ešte chránené autorským právom;
// "web" = tieto fotografie nahradí schéma alebo ilustrácia.
#nastav-verziu("osobna")

// ---- Slovenčina a štýl -------------------------------------------------
#states.localization.update(sk)
#show: popisy-sk
#show: predlozky-sk
#show: cislovanie-styl
#show: zoznamy-strany     // čísla strán v zoznamoch podľa skutočnej polohy obrázka
#show: zahlavie-stran     // záhlavie aj na nepárnych stranách Obsahu, Literatúry…
#show heading.where(level: 1): set text(hyphenate: false)
// Dlhé názvy kapitol v banneri: nenechať na druhom riadku jediné slovo.
#show heading.where(level: 1): set text(costs: (runt: 10000%))
#show heading.where(level: 1): set par(linebreaks: "optimized")
// Banner bez zarovnania do bloku, inak sa v dvojriadkových názvoch
// (napr. kap. 8) neúmerne rozťahujú medzery medzi slovami.
#show heading.where(level: 1): set par(justify: false)
// Názvy, ktoré sa do bannera nezmestia na jeden riadok (od 45 znakov),
// sa v banneri zalomia za dvojbodkou. Obsah a záhlavia sa nemenia.
#let text-nadpisu(c) = if type(c) == str { c } else if c.has("text") { c.text } else if c.has("children") { c.children.map(text-nadpisu).join() } else if c.has("body") { text-nadpisu(c.body) } else { " " }
#show heading.where(level: 1): it => {
  let s = text-nadpisu(it.body)
  if s.clusters().len() >= 45 and s.contains(": ") {
    show ": ": [:#linebreak()]
    it
  } else { it }
}
// Šablóna bookly pridáva za každý vzorec medzeru; pri vzorcoch v texte
// by sa potom vysádzala medzera pred bodkou či čiarkou („a³ .“).
#show math.equation.where(block: false): it => box(it)
// -----------------------------------------------------------------------

#show: front-matter

#include "kapitoly/predhovor.typ"

// Hlavná časť (Obsah) musí začínať na pravej (nepárnej) strane s číslom 1,
// aby kapitoly otvárané vpravo mali nepárne čísla strán. Prípadná vložená
// prázdna strana je bez záhlavia a čísla. (Pôvodný zlom „na párnu“
// vkladal pred Obsah dve prázdne strany, prvú so záhlavím predhovoru.)
#{
  set page(header: none, footer: none)
  pagebreak(to: "odd", weak: true)
}

#show: main-matter
#counter(page).update(1)

#tableofcontents

// Kapitoly sa budú pridávať postupne -- stačí odkomentovať riadok
// s časťou a kapitolou. Názvy sú pracovné, podľa osnovy.

#part[Ako sa vyšetruje záhada]
#include "kapitoly/ch01.typ"      // Víly z Cottingley: keď uveril aj otec Sherlocka Holmesa
#include "kapitoly/ch02.typ"      // Keď mali pravdu svedkovia: kamene z neba, obrie vlny a guľové blesky
#include "kapitoly/ch03.typ"      // Tvár na Marse: prečo vidíme, čo tam nie je

#part[Tvory z legiend]
#include "kapitoly/ch04.typ"      // Lochnesská príšera: od novej cesty po DNA z jazera
#include "kapitoly/ch05.typ"      // Yeti a bigfoot: stopy v snehu a film z Bluff Creek
#include "kapitoly/ch06.typ"      // Čupakabra: upír z Portorika
#include "kapitoly/ch07.typ"      // Morské hady a kraken: od rytín po živého kalmára
#include "kapitoly/ch08.typ"      // Prežili dinosaury? Mokele-mbembe, Zuiyo Maru a lietajúce jaštery
#include "kapitoly/ch09.typ"      // Zvieratá, ktoré „neexistovali“: okapi, latiméria a saola

#part[Návštevníci z neba]
#include "kapitoly/ch10.typ"      // Rok lietajúcich tanierov: od strašidelných rakiet po Kennetha Arnolda
#include "kapitoly/ch11.typ"      // Roswell: balón, ktorý sa stal legendou
#include "kapitoly/ch12.typ"      // Vláda vyšetruje: Blue Book, Condonova správa a Oblasť 51
#include "kapitoly/ch12b.typ"     // Muži v čiernom
#include "kapitoly/ch13.typ"      // Blízke stretnutia a únosy: Hynekova stupnica, Hillovci a Rendlesham
//   POZOR: sem patria aj „krycie spomienky“ (sovy pri únosoch, Strieber: Communion, 1987)
#include "kapitoly/ch14.typ"      // Svetlá na oblohe: Venuša, rakety a satelity
//   (autokinetický efekt z kap. 3 je už zapracovaný v podkapitole 14.2)
#include "kapitoly/ch15.typ"      // Videá z kokpitov: od Nimitzu po AARO
#include "kapitoly/ch16.typ"      // Záhady Mesiaca: hudba, zvonenie a pristátie

#part[Záhady dávnych svetov]
#include "kapitoly/ch17.typ"      // Kto postavil pyramídy?
#include "kapitoly/ch18.typ"      // Bohovia z vesmíru? Nazca, Stonehenge a kráčajúce moai
#include "kapitoly/ch19.typ"      // Atlantída: Platónov príbeh a Santorini
#include "kapitoly/ch20.typ"      // Dinosaury vedľa ľudí? Paluxy, Acámbaro, kamene z Icy a Zillmer
#include "kapitoly/ch21.typ"      // Nemožné artefakty: od Antikythery po krištáľové lebky
#include "kapitoly/ch22.typ"      // Voynichov rukopis a nerozlúštené písma
#include "kapitoly/ch23.typ"      // Dvanásta planéta: Sitchin, Anunnaki a Planéta Deväť
#include "kapitoly/ch24.typ"      // Piltdownský človek: podvrh, ktorý klamal vedcov

#part[Strach, čary a kliatby]
#include "kapitoly/ch25.typ"      // Hon na čarodejnice
#include "kapitoly/ch26.typ"      // Salem 1692
#include "kapitoly/ch27.typ"      // Upíri: od srbských dedín po Draculu
#include "kapitoly/ch28.typ"      // Čachtická pani: netvor, alebo obeť?
#include "kapitoly/ch29.typ"      // Tutanchamónova kliatba

#part[Tajné spolky a vyrobené záhady]
#include "kapitoly/ch30.typ"      // Templári a ich poklad
#include "kapitoly/ch31.typ"      // Priorstvo sionské: ako sa vyrába záhada

#part[Záhadné miesta a udalosti]
#include "kapitoly/ch32.typ"      // Bermudský trojuholník
#include "kapitoly/ch33.typ"      // Tunguzská udalosť
#include "kapitoly/ch34.typ"      // Keď z neba padajú vtáky: Beebe, Jatinga a Hitchcockove Vtáky
#include "kapitoly/ch35.typ"      // Ďatlovov priesmyk
#include "kapitoly/ch36.typ"      // Mary Celeste a lode duchov
#include "kapitoly/ch37.typ"      // Bludičky a svetlá z Hessdalenu

#part[Duchovia a myseľ]
#include "kapitoly/ch38.typ"      // Spiritisti: Houdini proti Conanovi Doylovi
#include "kapitoly/ch39.typ"      // Strašidelné domy: Borley a dom, ktorý straší sám
#include "kapitoly/ch39b.typ"     // Poltergeisty: dieťa v strede domu
#include "kapitoly/ch40.typ"      // Warrenovci: Amityville, Enfield a bábika Annabelle
#include "kapitoly/ch41.typ"      // Výlet do minulosti: Versailles 1901 a príbehy o posunoch v čase (Fentz, Taured, Lang v rámčeku)
#include "kapitoly/ch42.typ"      // Telepatia a projekt Stargate
#include "kapitoly/epilog.typ"    // Epilóg: čo ostáva otvorené

#show: appendix

// Štýl iso-690-numeric vysádza „(prel..)“ a „…?.“ – opraví sa to tu.
#show bibliography: it => {
  show "..)": ".)"
  show "?.": "?"
  show "!.": "!"
  // Zalomené URL bez opakovaného spojovníka (slovenské delenie ho opakuje)
  show link: set text(lang: "en")
  // Dlhé URL by v zarovnanom odseku roztiahli medzery
  set par(justify: false)
  // „and others“ → „a kol.“ (bodku za menami pridáva štýl sám)
  show "a OTHERS": "a kol"
  show "technical report": "Technická správa"
  it
}
#bibliography(
  "literatura.bib",
  title: [Literatúra],
  full: true,                 // vypíše aj necitované položky
  style: "iso690-numeric-kniha.csl",
)

// Adresy licencií sa smú zalomiť len za lomkou, nie uprostred slova.
#[
  #show regex("https?://\\S+"): it => {
    let s = it.text.replace(regex("([^/])/([^/]|$)"), m => m.captures.at(0) + "/\u{200B}" + m.captures.at(1))
    s.split("\u{200B}").map(box).join(sym.zws)
  }
  #include "kapitoly/zdroje-obrazkov.typ"
]

#context if query(figure.where(kind: "mapa")).len() > 0 { zoznam-map }
#listoffigures
#context if query(figure.where(kind: table)).len() > 0 { listoftables }
