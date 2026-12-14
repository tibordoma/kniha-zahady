#import "@preview/bookly:5.1.1": *
#import "../styl.typ": *

// Zoznam obrázkov s licenciami Creative Commons. Licencie CC 2.0 – 3.0
// vyžadujú odkaz na znenie licencie, preto sú tu na jednom mieste.
// Pri ďalších kapitolách sem doplniť nové obrázky s licenciou CC.

#heading(numbering: none, outlined: true)[Zdroje obrázkov]

Väčšina prevzatých obrázkov v knihe sú voľné diela. Ich pôvod je uvedený priamo v popise pod obrázkom. Pri obrázkoch, ktoré autori uverejnili pod licenciou Creative Commons, uvádzame tu aj presný názov súboru a odkaz na znenie licencie. Ak pri položke nie je uvedené inak, obrázky boli len zmenšené. Ilustrácia na obálke bola vytvorená umelou inteligenciou. Schémy a mapy, pri ktorých nie je uvedený iný zdroj, nakreslil autor knihy; mapové podklady pochádzajú z projektu Natural Earth (voľné dielo). Ilustrácie označené ako vytvorené umelou inteligenciou slúžia len na priblíženie opisov svedkov a nie sú dokumentárnymi obrazmi.

#{
  set par(first-line-indent: 0pt, justify: false)
  set text(size: 0.9em)
  let polozka(ref-label, autor, subor, licencia, url, uprava: none) = block(above: 0.9em, below: 0.9em)[
    #strong[Obrázok #ref(ref-label)] – #autor. Wikimedia Commons, súbor #emph(subor). Licencia #licencia, #link(url)[#url].#if uprava != none [ #uprava]
  ]
  polozka(<fig:urquhart>, [James Stewart (2008), Geograph Britain and Ireland], [Loch Ness from above Urquhart Castle - geograph.org.uk - 1789664.jpg], [CC BY-SA 2.0], "https://creativecommons.org/licenses/by-sa/2.0/")
  polozka(<fig:skalp>, [Nuno Nogueira (2005)], [Yetiscalp.JPG], [CC BY-SA 2.5], "https://creativecommons.org/licenses/by-sa/2.5/")
  polozka(<fig:gigantopitek>, [Mark A. Wilson (Wilson44691), 2012], [Gigantopithecus blacki mandible 010112.jpg], [CC BY-SA 3.0], "https://creativecommons.org/licenses/by-sa/3.0/")
  polozka(<fig:kojot>, [Franco Folini (2012)], [Mangy coyote Año Nuevo State Park.jpg], [CC BY-SA 2.0], "https://creativecommons.org/licenses/by-sa/2.0/")
  polozka(<fig:clnozobec>, [Olaf Oliviero Riemer (2010), vtáčí park Walsrode], [Balaeniceps rex (Schuhschnabel - Shoebill) - Weltvogelpark Walsrode 2010-10.jpg], [CC BY-SA 3.0], "https://creativecommons.org/licenses/by-sa/3.0/")
  polozka(<fig:latimeria>, [Bruce A. S. Henderson (2019)], [Coelacanth off Pumula on the KwaZulu-Natal South Coast, South Africa, on 22 November 2019.png], [CC BY 4.0], "https://creativecommons.org/licenses/by/4.0/")
  polozka(<fig:saola>, [Dao Nguyen a James Hardcastle (2004), iNaturalist], [Pseudoryx nghetinhensis 318196.jpg], [CC BY 4.0], "https://creativecommons.org/licenses/by/4.0/")
  polozka(<fig:giza>, [Ricardo Liberato (2006)], [All Gizah Pyramids.jpg], [CC BY-SA 2.0], "https://creativecommons.org/licenses/by-sa/2.0/", uprava: [Obrázok bol orezaný.])
  polozka(<fig:lomena>, [Darer101 (2023)], [Bent Pyramid of Snofru.jpg], [CC BY-SA 4.0], "https://creativecommons.org/licenses/by-sa/4.0/", uprava: [Obrázok bol orezaný.])
  polozka(<fig:kolibrik>, [Diego Delso (2015), delso.photo], [Líneas de Nazca, Nazca, Perú, 2015-07-29, DD 52.JPG], [CC BY-SA 4.0], "https://creativecommons.org/licenses/by-sa/4.0/")
  polozka(<fig:tongariki>, [Rivi (2006)], [Ahu Tongariki.jpg], [CC BY-SA 3.0], "https://creativecommons.org/licenses/by-sa/3.0/")
  polozka(<fig:akrotiri>, [Ad Meskens (2019)], [Akrotiri Archeological Excavation 11.jpg], [CC BY-SA 4.0], "https://creativecommons.org/licenses/by-sa/4.0/")
  polozka(<fig:paluxy>, [Tom Dill (2011), Flickr], [Paluxy River dinosaur tracks with human for scale.jpg], [CC BY 2.0], "https://creativecommons.org/licenses/by/2.0/")
  polozka(<fig:acambaro>, [Brattarb], [Muzeo Julsrud 17.JPG], [CC BY-SA 3.0], "https://creativecommons.org/licenses/by-sa/3.0/")
  polozka(<fig:ica>, [Brattarb], [Ica stones3.JPG], [CC BY-SA 3.0], "https://creativecommons.org/licenses/by-sa/3.0/")
  polozka(<fig:fragment-a>, [Logg Tandy (2025)], [Antikythera Fragment A (Front).webp], [CC BY 4.0], "https://creativecommons.org/licenses/by/4.0/", uprava: [Obrázok bol prevedený do formátu JPEG a zmenšený.])
  polozka(<fig:dendera>, [Alf Kontermann (2006)], [Relief von Dendera li.jpg], [CC BY-SA 2.5], "https://creativecommons.org/licenses/by-sa/2.5/")
  polozka(<fig:lebka>, [Mike Peel (2009), www.mikepeel.net], [Crystal Skull at the British Museum.jpg], [CC BY-SA 4.0], "https://creativecommons.org/licenses/by-sa/4.0/")
  polozka(<fig:linearne-a>, [Zde (2025)], [Linear A tablet from Zakros, AM Sitia, 258625.jpg], [CC BY-SA 4.0], "https://creativecommons.org/licenses/by-sa/4.0/")
  polozka(<fig:rosetta>, [Hans Hillewaert (2007)], [Rosetta Stone.JPG], [CC BY-SA 4.0], "https://creativecommons.org/licenses/by-sa/4.0/")
  polozka(<fig:neptun>, [NASA/JPL/Voyager-ISS, spracovanie Aster Cowart (1989), Flickr], [Neptune - Voyager 2 (29347980845) flatten crop.jpg], [CC BY 2.0], "https://creativecommons.org/licenses/by/2.0/")
  polozka(<fig:rubin>, [Rubin Observatory/NOIRLab/NSF/AURA/B. Quint (2022)], [Vera C. Rubin Observatory, iotw2229a - Night Light.jpg], [CC BY 4.0], "https://creativecommons.org/licenses/by/4.0/")
  polozka(<fig:ct-spicak>, [Isabelle De Groote a kol. (2016), Royal Society Open Science], [CT scan Piltdown Man.jpg], [CC BY 4.0], "https://creativecommons.org/licenses/by/4.0/")
  polozka(<fig:mapa-village>, [Norman B. Leventhal Map Center, Boston Public Library (2009), Flickr], [Map of Salem Village 1692 (3719859897).jpg], [CC BY 2.0], "https://creativecommons.org/licenses/by/2.0/", uprava: [Obrázok bol orezaný.])
  polozka(<fig:memorial>, [Christine Zenino (2008), Flickr], [Salem Witch Trials Memorial.jpg], [CC BY 2.0], "https://creativecommons.org/licenses/by/2.0/")
  polozka(<fig:van-swieten>, [El bes (2008)], [Gerard van Swieten Kaiserbild.jpg], [CC BY-SA 3.0], "https://creativecommons.org/licenses/by-sa/3.0/")
  polozka(<fig:bytca>, [Schliemann (2013)], [Bytčiansky zámok b.jpg], [CC BY-SA 3.0], "https://creativecommons.org/licenses/by-sa/3.0/")
  polozka(<fig:cachtice-hrad>, [LMih (2011)], [Čachtice, hrad, Slovensko.jpg], [CC BY-SA 3.0], "https://creativecommons.org/licenses/by-sa/3.0/")
  polozka(<fig:rosslyn>, [Eirian Evans (2021), Geograph], [Rosslyn Chapel - geograph.org.uk - 7133318.jpg], [CC BY-SA 2.0], "https://creativecommons.org/licenses/by-sa/2.0/")
  polozka(<fig:magdala>, [Reinhard Wolf (2006)], [Rennes le Chateau Turm.jpg], [CC BY-SA 3.0], "https://creativecommons.org/licenses/by-sa/3.0/")
  polozka(<fig:gnomon>, [PHGCOM (2007)], [Gnomon Saint Sulpice.jpg], [CC BY-SA 3.0], "https://creativecommons.org/licenses/by-sa/3.0/")
  polozka(<fig:celjabinsk>, [Nikita Plekhanov (2013)], [Chelyabinsk meteor trace 15-02-2013.jpg], [CC BY-SA 3.0], "https://creativecommons.org/licenses/by-sa/3.0/")
  polozka(<fig:vlhovec>, [Walter Siegmund (2008)], [Agelaius phoeniceus 0110 taxo.jpg], [CC BY-SA 3.0], "https://creativecommons.org/licenses/by-sa/3.0/")
  polozka(<fig:jatinga>, [GeoEvan (2023)], [Overhead view of Jatinga village, Assam.jpg], [CC BY 4.0], "https://creativecommons.org/licenses/by/4.0/")
  polozka(<fig:tribute>, [Brian Tofte-Schumacher (2011), Flickr], [CanonLumièreNY5294681087 1b4c59ec28 b.jpg], [CC BY-SA 2.0], "https://creativecommons.org/licenses/by-sa/2.0/")
  polozka(<fig:vichrovnik>, [Mike Baird (2008), Flickr], [Sooty Shearwater.jpg], [CC BY 2.0], "https://creativecommons.org/licenses/by/2.0/")
  polozka(<fig:pseudo-nitzschia>, [Oregon State University (2017), Flickr], [Pseudo-nitzschia.jpg], [CC BY-SA 2.0], "https://creativecommons.org/licenses/by-sa/2.0/")
  polozka(<fig:potter-school>, [Frank Schulenburg (2012)], [Bodega Schoolhouse (cropped).jpg], [CC BY-SA 3.0], "https://creativecommons.org/licenses/by-sa/3.0/")
  polozka(<fig:datlov>, [Piotr Bartolomej (1958), Flickr], [Поход на Приполярный Урал (январь 1958 года) - 51906749096.jpg], [CC BY-SA 2.0], "https://creativecommons.org/licenses/by-sa/2.0/")
  polozka(<fig:stan-1958>, [Piotr Bartolomej (1958), Flickr], [Поход на Приполярный Урал (январь 1958 года) - 51906843848.jpg], [CC BY-SA 2.0], "https://creativecommons.org/licenses/by-sa/2.0/")
  polozka(<fig:cintorin>, [Vyacheslav Bukharov (2024)], [Mikhailovskoe Cemetery in Yekaterinburg (June 2024) - 5.jpg], [CC BY-SA 4.0], "https://creativecommons.org/licenses/by-sa/4.0/")
  polozka(<fig:hessdalen-1953>, [neznámy autor (1953), Arkivverket/Riksarkivet], [Hessdalen - Fo30141603210085.jpg], [CC BY-SA 4.0], "https://creativecommons.org/licenses/by-sa/4.0/")
  polozka(<fig:nestastna-mumia>, [amanderson2 (2022), Flickr], [The Unlucky Mummy, British Museum.jpg], [CC BY 2.0], "https://creativecommons.org/licenses/by/2.0/")
  polozka(<fig:harrisville>, [B. Michael Zuckerman (okolo 1975)], [Harrisville Mill Dam, Burrillville, RI.jpg], [CC BY-SA 4.0], "https://creativecommons.org/licenses/by-sa/4.0/")
  polozka(<fig:amityville-vianoce>, [galfred (2006), Flickr], [Amityville New York.jpg], [CC BY 2.0], "https://creativecommons.org/licenses/by/2.0/")
  polozka(<fig:union>, [Karl Thomas Moore (2016)], [Union Graveyard III.jpg], [CC BY-SA 4.0], "https://creativecommons.org/licenses/by-sa/4.0/")
  polozka(<fig:trianon>, [Coyau (2011)], [Petit Trianon, façade nord 01.jpg], [CC BY-SA 3.0], "https://creativecommons.org/licenses/by-sa/3.0/")
  polozka(<fig:belveder>, [časť (b): Coyau (2011)], [Petit Trianon, temple de l'Amour 01.jpg], [CC BY-SA 3.0], "https://creativecommons.org/licenses/by-sa/3.0/")
}
