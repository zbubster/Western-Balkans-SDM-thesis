// zakladni udaje

#let author = "Jakub Rataj"
#let title_cz = "Modelování rozšíření balkánských horských endemitů"
#let title_en = "Distribution modeling of endemic species of the Balkan Peninsula"

#let thesis_type = "Diplomová práce"
#let supervisor = "Mgr. Jan Smyčka, Ph.D."
#let place = "Praha"
#let year = "2026"
#let datum = datetime.today().display("[day]. [month]. [year]")

#let logo_path = "obj/pic/logo_uk.png"

// # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - #
// main settings for whole documnet

#set document(title: title_cz, author: author)
#set page(
  paper: "a4",
  margin: (left: 30mm, right: 25mm, top: 25mm, bottom: 25mm),
  numbering: none,
)
#set text(font: "Libertinus Serif", size: 12pt, lang: "cs")
#set par(
  justify: true,
  leading: 0.65em,
  first-line-indent: (
    amount: 1.25em,
    all: true,
  ),
)

// words splitting on the end of the line turned off
#set text(hyphenate: false)

// chapter numbering
#set heading(numbering: "1.")

// tables: caption TOP
#show figure.where(kind: table): set figure.caption(position: top)
// figures: caption BOTTOM
#show figure.where(kind: image): set figure.caption(position: bottom)

///////////////////////////////////////////////////////////////////////


#heading(level: 1, numbering: none, outlined: false)[Abstrakt]

#v(7pt)

Současné rozšíření horských rostlin odráží nejen jejich ekologické nároky, ale také proměny dostupnosti vhodných stanovišť v průběhu minulosti. V pohořích západního Balkánu přitom zůstávají ekologické a historické souvislosti rozšíření mnoha rostlinných druhů nedostatečně prozkoumány. Tato práce se prostřednictvím modelů rozšíření druhů (SDM) zabývá ekologickými nároky šesti druhů balkánských horských rostlin (_Gentiana dinarica_, _Gentiana tergestina_, _Primula kitaibeliana_, _Phyteuma orbiculare_, _Phyteuma pseudorbiculare_ a _Saxifraga blavii_) a časovou dynamikou rozšíření jejich potenciálně vhodných stanovišť. Na základě presenčních a absenčních dat získaných převážně vlastním terénním průzkumem, koncipovaným přímo pro potřeby SDM, byly metodou ensemble of small models (ESM) sestaveny modely ve čtyřech prostorových rozlišeních (100, 200, 500 a 1000 m).

I přes metodologická omezení spojená s modelováním v horském prostředí vykazovaly modely u většiny studovaných druhů poměrně dobrou diskriminační schopnost, přičemž jemnější prostorové rozlišení ani větší množství výskytových dat nevedly konzistentně k vyšší výkonnosti modelů. Výskyt studovaných druhů byl asociován především s klimatickými proměnnými, krajinným pokryvem a horninovým substrátem, zatímco vztahy k topografickým prediktorům byly oproti očekávání většinou nevýrazné. Navzdory podobnému charakteru současného rozšíření vhodných stanovišť studovaných druhů naznačují projekce do posledního glaciálního maxima jejich rozdílnou prostorovou dynamiku: u druhů _G. tergestina_ a _S. blavii_ sestup do nižších poloh, u _G. dinarica_ a _P. pseudorbiculare_ geografický přesun oblastí s vysokou vhodností. Projekce do holocenního klimatického optima a budoucích klimatických podmínek naznačují u většiny druhů ústup vhodných stanovišť, ačkoli výjimku představuje _P. kitaibeliana_, u níž modely predikují nárůst vhodnosti v nejvyšších polohách. Jako omezení modelů se ukázalo pravděpodobně neúplné zachycení ekologické niky některých druhů, nedostatečné zachycení mikrostanovištní heterogenity prediktory a zvýšená míra environmentální extrapolace při projekcích do teplejších klimatických podmínek. Navzdory omezením práce poskytuje podklady pro formulování biogeografických hypotéz a pro navazující výzkum ekologie a populační historie západobalkánské horské flóry.

#v(4mm)
*Klíčová slova:* Balkánský poloostrov, alpinská flóra, modelování rozšíření druhů (SDM), klimatické změny, prostorové rozlišení
