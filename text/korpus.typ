// diplomka je věc
//
//
// zakladni udaje

#let author = "Jakub Rataj"
#let title_cz = "Modelování rozšíření balkánských horských endemitů"
#let title_en = "Distribution modeling of endemic species of the Balkans peninsula"

#let thesis_type = "Diplomová práce"
#let supervisor = "Mgr. Jan Smyčka Ph.D."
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

// # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - #
// helpers

// chapter pagebreak helper
/*
#let chapter(title) = {
  pagebreak()
  heading(level: 1)[#title]
}
*/

#import "typst/functions/extrapol_proj_grid.typ": extrapol_proj_grid
#import "typst/functions/esm_shape_noextrapol_proj_grid.typ": esm_shape_noextrapol
#import "typst/functions/respcurves_grid.typ": response-curves-grid
#import "typst/functions/respcurves_common_grid.typ": response-curves-common-grid

// # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - #
// main page

#align(center)[
  #text(size: 16pt)[*Univerzita Karlova*]
  #v(1mm)
  #text(size: 14pt)[*Přírodovědecká fakulta*]
]

#v(9mm)

#align(center)[
  Studijní program:
  #v(-1mm)
  Botanika ‒ Geobotanika
]

#v(10mm)

#align(center)[#image(logo_path, width: 50mm)]

#v(10mm)

#align(center)[
  *Jakub Rataj*
]

#v(5mm)

#align(center)[
  #title_cz
  #v(-1mm)
  #title_en
]

#v(10mm)

#align(center)[
  Typ závěrečné práce:
  #v(-1mm)
  Diplomová práce
]

#v(10mm)

#align(center)[
  Vedoucí práce:
  #v(-1mm)
  #supervisor
]

#v(0.5fr)

#align(center)[Praha, 2026]

#v(0.3fr)

// # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - #
// prohlaseni, podekovani

#pagebreak()

#v(10pt)

#heading(level: 1, numbering: none, outlined: false)[Prohlášení]

#v(10pt)

#align(
  left,
)[
  #block(
    width: 90%,
  )[
    Prohlašuji, že jsem tuto diplomovou práci vypracoval samostatně, že jsem uvedl a řádně citoval všechny použité prameny a že práce nebyla využita k získání jiného nebo stejného titulu.
  ]
]

#v(10pt)

#block(
  [
    V Praze dne #datum
  ]
)

#block(
      width: 90%,
    )[
      #align(
        right,
        [
          Jakub Rataj
        ]
      )
    ]


#v(300pt)

#heading(level: 1, numbering: none, outlined: false)[Poděkování]

#v(10pt)

#align(
  left,
)[
  #block(
    width: 90%,
  )[
    Na tomto místě bych rád poděkoval všem, kteří mě během psaní této práce a během celého studia podporovali. V první řadě patří vděk mému školiteli Honzovi za neutuchající podporu a trpělivost, díky nimž mohla tato práce vzniknout, za všechny vzpomínky z terénu i za četné vhledy a poznámky, které tuto práci posouvaly dál. Veliké díky patří také mé rodině, která nade mnou nezlomila hůl a trpělivě mě podporovala, a přátelům, kteří byli vždy poblíž, když má frustrace přerůstala únosnou mez. V neposlední řadě bych rád poděkoval celému pedagogickému sboru a studenstvu Katedry za četné připomínky k podobě práce, především však za přátelskou atmosféru, která se nesla celým studiem.
  ]
]

// # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - #
// abstrakty

#pagebreak()
#heading(level: 1, numbering: none, outlined: false)[Abstrakt]

#v(7pt)

Současné rozšíření horských rostlin odráží nejen jejich ekologické nároky, ale také proměny dostupnosti vhodných stanovišť v průběhu minulosti. V pohořích západního Balkánu přitom zůstávají ekologické a historické souvislosti rozšíření mnoha rostlinných druhů nedostatečně prozkoumány. Tato práce se prostřednictvím modelů rozšíření druhů (SDM) zabývá ekologickými nároky šesti druhů balkánských horských rostlin (_Gentiana dinarica_, _Gentiana tergestina_, _Primula kitaibeliana_, _Phyteuma orbiculare_, _Phyteuma pseudorbiculare_ a _Saxifraga blavii_) a časovou dynamikou rozšíření jejich potenciálně vhodných stanovišť. Na základě presenčních a absenčních dat získaných převážně vlastním terénním průzkumem, koncipovaným přímo pro potřeby SDM, byly metodou ensemble of small models (ESM) sestaveny modely ve čtyřech prostorových rozlišeních (100, 200, 500 a 1000 m).

I přes metodologická omezení spojená s modelováním v horském prostředí vykazovaly modely u většiny studovaných druhů poměrně dobrou diskriminační schopnost, přičemž jemnější prostorové rozlišení ani větší množství výskytových dat nevedly konzistentně k vyšší výkonnosti modelů. Výskyt studovaných druhů byl asociován především s klimatickými proměnnými, krajinným pokryvem a horninovým substrátem, zatímco vztahy k topografickým prediktorům byly oproti očekávání většinou nevýrazné. Navzdory podobnému charakteru současného rozšíření vhodných stanovišť studovaných druhů naznačují projekce do posledního glaciálního maxima jejich rozdílnou prostorovou dynamiku: u druhů _G. tergestina_ a _S. blavii_ sestup do nižších poloh, u _G. dinarica_ a _P. pseudorbiculare_ geografický přesun oblastí s vysokou vhodností. Projekce do holocenního klimatického optima a budoucích klimatických podmínek naznačují u většiny druhů ústup vhodných stanovišť, ačkoli výjimku představuje _P. kitaibeliana_, u níž modely predikují nárůst vhodnosti v nejvyšších polohách. Jako omezení modelů se ukázalo pravděpodobně neúplné zachycení ekologické niky některých druhů, nedostatečné zachycení mikrostanovištní heterogenity prediktory a zvýšená míra environmentální extrapolace při projekcích do teplejších klimatických podmínek. Navzdory omezením práce poskytuje podklady pro formulování biogeografických hypotéz a pro navazující výzkum ekologie a populační historie západobalkánské horské flóry.

#v(4mm)
*Klíčová slova:* Balkánský poloostrov, alpinská flóra, modelování rozšíření druhů (SDM), klimatické změny, prostorové rozlišení


#pagebreak()
#heading(level: 1, numbering: none, outlined: false)[Abstract]

#v(7pt)

The present-day distribution of mountain plants reflects not only their ecological requirements but also past changes in the availability of suitable habitats. In the mountains of the western Balkans, however, the ecological and historical factors underlying the distribution of many plant species remain poorly understood. This thesis uses species distribution models (SDMs) to investigate the ecological requirements of six Balkan mountain plant species (_Gentiana dinarica_, _Gentiana tergestina_, _Primula kitaibeliana_, _Phyteuma orbiculare_, _Phyteuma pseudorbiculare_ and _Saxifraga blavii_) and the temporal dynamics of their potentially suitable habitats. Based on presence and absence data obtained primarily through original field surveys specifically designed for SDM purposes, models were developed using the ensemble of small models (ESM) approach at four spatial resolutions (100, 200, 500 and 1000 m).

Despite the methodological challenges associated with modelling species distributions in mountainous environments, the models exhibited relatively good discriminatory ability for most of the studied species, with neither finer spatial resolution nor larger sample sizes consistently resulting in improved model performance. Species occurrences were primarily associated with climatic variables, land cover and geological substrate, whereas relationships with topographic predictors were generally weak, contrary to expectations. Despite similarities in the present-day distribution patterns of suitable habitats, projections to the Last Glacial Maximum suggest contrasting spatial dynamics among the studied species: a shift towards lower elevations for _G. tergestina_ and _S. blavii_, and a geographical shift in areas of high habitat suitability for _G. dinarica_ and _P. pseudorbiculare_. Projections to the Holocene Climatic Optimum and future climatic conditions suggest a contraction of suitable habitats for most species, with the exception of _P. kitaibeliana_, for which the models predict increased habitat suitability at the highest elevations. The identified model limitations include the likely incomplete characterisation of the ecological niches of some species, the insufficient ability of predictors to capture microhabitat heterogeneity, and increased environmental extrapolation when projecting models to warmer climatic conditions. Despite these limitations, this thesis provides a basis for formulating biogeographical hypotheses and for further research into the ecology and population history of the western Balkan mountain flora.

#v(4mm)
*Keywords:* Balkan Peninsula, alpine flora, species distribution modelling (SDM), climate change, spatial resolution

// # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - #
// přehled použitých zkratek
#pagebreak()
#heading(level: 1, numbering: none, outlined: false)[Přehled použitých zkratek]

#v(7pt)

AUC ‒ area under the ROC curve, plocha pod ROC křivkou

CTA ‒ klasifikační stromy

CV ‒ cross-validation, křížová validace

DEM ‒ digital elevation model, digitální model reliéfu

EO, DPZ ‒ Earth observation, dálkový průzkum Země

ESM ‒ ensemble of small models

GAM ‒ generalized additive model, zobecněný aditivní model

GBM ‒ boosted regression trees

GLiM ‒ Global Lithological Map

GLM ‒ generalized linear model, zobecněný lineární model

GPS ‒ Global Positioning System

HCO ‒ Holocene Climatic Optimum, holocénní klimatické optimum

HLI ‒ heat load index

LGM ‒ Last Glacial Maximum, poslední glaciální maximum

MARS ‒ multivariate adaptive regression splines

RF ‒ random forest

S-D ‒ Somersovo D

SDM ‒ species distribution modelling, modelování rozšíření druhů,
#linebreak() #h(50pt)
modelování rozšíření potenciálně vhodných stanovišť

SSP ‒ shared socioeconomic pathways, scénáře socioekonomického vývoje

TPI ‒ topographic position index

TRI ‒ terrain ruggedness index

TWI ‒ topographic wetness index

// # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - #
// obsah

#pagebreak()
#heading(level: 1, numbering: none, outlined: false)[Obsah]
#v(7pt)
#outline(title: none, depth: 10)

// # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - #
// úvod

#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)
#set par(justify: true, leading: 0.65em, first-line-indent: 0.75cm)

= Úvod

#v(7pt)

Porozumění faktorům, které podmiňují rozšíření druhů v geografickém prostoru a jeho proměny v čase, představuje jednu ze základních otázek ekologie a biogeografie. Zvláště zajímavým studijním systémem jsou v tomto ohledu horské oblasti, v nichž se prostorová heterogenita prostředí prolíná se specifickou dynamikou dostupnosti vhodných stanovišť v čase @rahbek_2019_MGH @birks2008alpines. Současné rozšíření horských rostlin tak nelze vnímat pouze jako odraz jejich ekologických nároků a současných podmínek prostředí, ale také jako důsledek historického vývoje jejich areálů @hewitt_2004_genetic. V kontextu těchto procesů stojí za pozornost Balkánský poloostrov, jelikož představuje jedno z nejvýznamnějších evropských center rostlinné diverzity a endemismu @spaniel2022plant, avšak poznání procesů, které formovaly současné rozšíření zdejších horských rostlin, zůstává poměrně omezené @ronikier2023high. Studium této oblasti navíc komplikuje nerovnoměrná botanická prozkoumanost a z ní pramenící omezená dostupnost kvalitních výskytových dat @uotila2017fifty. Jedním z nástrojů umožňujících studovat vztahy mezi pozorovaným rozšířením druhů a podmínkami prostředí a na jejich základě usuzovat na možnou podobu prostorového rozložení vhodných stanovišť v minulosti či budoucnosti jsou modely rozšíření druhů (či také modely rozšíření vhodných stanovišť, _species distribution models_, SDM) @elith2009SDM. Právě v horském prostředí však jejich využití naráží na řadu metodologických omezení, spojených zejména s dostupností kvalitních výskytových dat @wisz2008effects, prostorovým měřítkem pozorovaných ekologických vztahů @moudry2023scale a jejich následnou přenositelností do odlišných podmínek prostředí. Tato práce se uvedenou problematikou zabývá na příkladu šesti druhů horských rostlin západního Balkánu, u nichž se snaží prozkoumat ekologické a biogeografické souvislosti jejich rozšíření v kontextu možností a omezení metod SDM.

== Horské oblasti jako centra biodiverzity a endemismu

#v(7pt)

Horské oblasti představují významná centra biologické diverzity a endemismu. Jejich druhová bohatost je důsledkem souběžného působení environmentální heterogenity, geografické izolace a specifické dynamiky areálů druhů v čase @rahbek_2019_MGH. Výrazná členitost reliéfu vytváří na relativně krátkých vzdálenostech širokou škálu stanovištních podmínek, které umožňují společný výskyt druhů s odlišnými ekologickými nároky @korner2004mountain. Horské prostředí tak poskytuje příležitosti nejen ke vzniku nových druhů, ale díky možnosti migrace podél environmentálních gradientů také k dlouhodobému přetrvávání starších evolučních linií @rahbek_2019_MGH @spaniel2022plant @smycka2022tempo.

Pro horské prostředí je charakteristické, že vhodné podmínky pro růst konkrétních druhů rostlin nejsou v prostoru rozmístěny rovnoměrně. S rostoucí nadmořskou výškou se mění teplotní režim, délka vegetační sezony, charakter sněhové pokrývky, dostupnost vody a další environmentální faktory @scherrer2011topographically. Mimo samotného vlivu nadmořské výšky hrají zásadní roli také další environmentální faktory, jako jsou orientace a sklon svahu nebo tvar reliéfu. Tyto přímo ovlivňují množství dopadajícího slunečního záření, distribuci sněhové pokrývky a v důsledku lokální teplotní podmínky @scherrer2011topographically. Takové mikroklimatické rozdíly mohou být tak výrazné, že i mezi prostorově blízkými stanovišti nalézáme dramatické změny ve složení flory @scherrer2011topographically. Dalším významným zdrojem environmentální heterogenity je geologické podloží, jehož charakter ovlivňuje chemické a fyzikální vlastnosti půd a může ovlivňovat specializaci a přežívání rostlinných druhů @reihl_2019_MGH. Prostorová heterogenita horského prostředí se tak promítá do mozaikovitého rozložení vhodných stanovišť konkrétních druhů a stejně tak do struktur a složení jednotlivých rostlinných společenstev.

Z hlediska rozšíření a evoluce jednotlivých druhů je neméně významná geografická izolace vysokohorských stanovišť. Populace horských rostlin mohou být odděleny rozsáhlými územími s odlišnými environmentálními podmínkami, která omezují jejich vzájemné propojení a v důsledku omezují genetický tok mezi jednotlivými populacemi @Love_2023_skyislands. Míra této izolace však není v čase konstantní. V průběhu klimatických oscilací může docházet k opakované fragmentaci areálů druhů a následnému obnovování kontaktu mezi dříve izolovanými populacemi. Tato dynamika, označovaná jako _speciation pump_, může podporovat evoluční diferenciaci populací a přispívat ke vzniku nových druhů @smycka2022tempo @reihl_2019_MGH. Tento mechanismus byl doložen například u evropských horských zástupců čeledi _Primulaceae_, kde ke speciaci často docházelo bez výraznější divergence ekologických nároků mezi sesterskými druhy @boucher_allopatric. Geografická izolace však není jediným mechanismem evoluční diferenciace horských rostlin. Významnou roli může hrát také adaptace na odlišné environmentální podmínky, která může přispívat ke vzniku reprodukční izolace i mezi prostorově blízkými populacemi @smycka2022tempo.

Současné rozšíření horských rostlin tak představuje výsledek působení řady vzájemně propojených mechanismů, jejichž význam se v geografickém prostoru i v průběhu času měnil. Vedle environmentální heterogenity a geografické izolace je proto nutné zohlednit historický vývoj areálů, a dlouhodobé změny vegetace, včetně těch vyvolaných lidskou činností.

=== Glaciální oscilace a postglaciální vývoj areálů <chap:glacial>

#v(7pt)

Ačkoli geografická izolace horských populací může podporovat vznik nových druhů, míra této izolace se v průběhu času měnila. Zásadní význam pro současné rozšíření a genetickou strukturu evropské flóry měly především klimatické oscilace během pleistocénu, tedy období přibližně před 2,58 milionu až 11,7 tisíci lety, charakterizovaného opakovaným střídáním chladných suchých glaciálů a teplejších vlhčích interglaciálů @hewitt_2004_genetic. Tyto změny ovlivňovaly výškové rozložení vegetačních stupňů, rozsah zalednění a prostorové uspořádání vhodných stanovišť @birks2008alpines. Ochlazování mohlo některým chladnomilným druhům umožňovat sestup do nižších nadmořských výšek, a tím také rozšiřování areálů a propojování dříve izolovaných populací @flantua_flickering, což v důsledku mohlo vést ke zpomalení alopatrické speciace @kadereit2017role. Na druhou stranu, rozsáhlé zalednění některých částí horských systémů mohlo omezovat dostupnost vhodných stanovišť a přispívat k fragmentaci populací v geograficky oddělených glaciálních refugiích na periferiích pohoří a nezaledněných částech horských masivů @smycka2022tempo @schonswetter_2005_molecular_evidence.

Mechanismy přežívání během glaciálních období byly pravděpodobně druhově specifické a mohly vést k odlišné dynamice areálů jednotlivých druhů. Některé chladnomilné rostliny mohly obsazovat rozsáhlejší území v nižších polohách a v otevřené periglaciální krajině, případně mohla část populací přežívat ve vyšších polohách na nezaledněných částech horských masivů, včetně nunataků, tedy vrcholů vyčnívajících nad okolní ledovcovou pokrývkou @holderegger2009discussion @birks2008alpines. Druhy, které nebyly na přicházející glaciální klima adaptovány byly vytlačeny do refugií v nižšich latitudiálních polohách, případně mohly přežívat na relativně malých vzájemně izolovaných refugiích. Výsledné rozšíření a propojenost vhodných stanovišť tak závisely nejen na intenzitě klimatických změn, ale zásadně také na charakteru reliéfu, rozsahu zalednění a druhově specifickém přežívání populací konkrétních druhů @birks2008alpines.

Následné interglaciální oteplování a ústup ledovců umožňovaly kolonizaci nově zpřístupněných území druhy z refugií, zatímco pro chladnomilné druhy znamenaly přesun vhodných klimatických podmínek do vyšších nadmořských výšek a postupné zmenšování a fragmentaci potenciálních areálů @hewitt_2004_genetic @birks2008alpines. Rostliny tak mohly z nižších refugií znovu kolonizovat odkryté vrcholové partie, zatímco vzestup horní hranice lesa zmenšoval rozlohu otevřených stanovišť v nižších částech horských masivů @birks2008alpines. Původně rozsáhlejší a místy propojené podhorské areály se proto během holocénu mohly postupně rozpadat na menší, vzájemně izolované populace soustředěné v nejvyšších částech jednotlivých pohoří @birks2008alpines @schonswetter_2005_molecular_evidence.

Tyto historické procesy mohou mít dlouhodobé důsledky pro geografickou i genetickou strukturu současných populací @hewitt_2004_genetic. Ani následné zpřístupnění vhodných stanovišť totiž nemuselo vést k jejich úplnému obsazení, pokud byla migrace omezena geografickými bariérami nebo disperzními vlastnostmi druhu. Takové zpoždění kolonizace vhodných stanovišť se označuje jako kolonizační dluh (_colonisation debt_) @soberon2005interpretation @dullinger2012postglacmigration. Současná absence rostliny v určité oblasti proto nemusí jednoznačně znamenat, že zdejší podmínky překračují její ekologické nároky, ale také kvůli výše zmíněným limitacím @spaniel2022plant @soberon2005interpretation.

=== Environmentální heterogenita

#v(7pt)

Topografie horského prostředí ovlivňuje rozšíření rostlin prostřednictvím řady vzájemně propojených environmentálních faktorů. Mimo obecného výškového gradientu hrají významnou roli lokální rozdíly v orientaci a sklonu svahů, zakřivení terénu a přítomnosti terénních depresí či vyvýšenin, které ovlivňují radiační a teplotní režim jednotlivých stanovišť @scherrer2011topographically. Význam těchto rozdílů ilustrují Scherrer a Körner (2011), kteří na 889 vegetačních plochách ve švýcarských Alpách v rozmezí 2200 a 2800 m.n.m. zjistili rozdíly v průměrných sezonních teplotách půdy dosahující 7.2 °C a v délce vegetační sezony přesahující 32 dní. Rozložení rostlinných druhů přitom odpovídalo jejich teplotním preferencím, kdy druhy charakteristické pro chladnější podmínky obsazovaly výrazně chladnější mikrostanoviště @scherrer2011topographically. Význam topografické členitosti pro rozložení vegetace doložili také v práci #cite(<opedal2015topography>, form: "prose"), když při srovnání různě členitých alpinských stanovišť v Norsku zjistili vyšší mikroklimatickou heterogenitu a o 15–55 % vyšší druhovou bohatost na členitějších lokalitách. Stanovištní heterogenita tak může díky vytořené variabilitě v environmentálních podmínkách umožňovat společný výskyt druhů s rozdílnými ekologickými nároky i na relativně malých plochách.

Významnou úlohu hraje topografie mimo jiné při prostorové distribuci sněhové pokrývky a vody. Vlivem převládajícího proudění vzduchu a tvaru reliéfu dochází k nerovnoměrnému ukládání sněhu, přičemž exponované hřebeny a svahy mohou zůstávat relativně málo zasněžené, zatímco v závětrných depresích a sníženinách se mohou hromadit výrazně mocnější sněhové vrstvy @litaor2008topographic. Délka trvání sněhové pokrývky následně ovlivňuje počátek a délku vegetační sezony, teplotní režim půdy i dostupnost vody během vegetačního období @litaor2008topographic. Rozdíly v načasování odtávání sněhu se tak mohou promítat do druhového složení vegetace i fenologie jednotlivých druhů. #cite(<winkler2018snowmelt>, form: "prose") například na alpinských stanovištích ve Skalistých horách doložili, že podél gradientu odtávání sněhu docházelo k výrazným změnám druhového složení a vegetační pokryvnosti, přičemž dřívější odtávání bylo spojeno s vyšší druhovou bohatostí a časnějším nástupem kvetení řady studovaných rostlin.

Vedle mikroklimatických a hydrologických podmínek ovlivňuje horský reliéf rozšíření rostlin také prostřednictvím geomorfologických procesů. Sklon svahu, jeho situace v rámci reliéfu a charakter povrchového materiálu ovlivňují intenzitu eroze, pohyb sedimentů i stabilitu půdního pokryvu. V místech vystavených opakovanému přemísťování materiálu mohou vznikat nestabilní často disturbovaná stanoviště, která omezují uchycování a dlouhodobé přežívání některých rostlin, zatímco pro jiné druhy může být oslabení konkurenčně schopných druhů přínosem. Význam těchto procesů doložili #cite(<giaccone2019geomorphology>, form: "prose"), kteří na 72 vegetačních plochách v západních Alpách zjistili, že geomorfologická dynamika patřila společně s teplotními charakteristikami mezi nejvýznamnější faktory vysvětlující druhové složení alpinské vegetace. Zahrnutí geomorfologické dynamiky navíc významně zlepšovalo model vysvětlení druhové bohatosti a pokryvnosti rostlin @giaccone2019geomorphology.

Vedle topograficky podmíněné stanovištní heterogenity může rozšíření horských rostlin významně omezovat také charakter geologického podloží. Rozdíly v horninovém složení ovlivňují půdní reakci, dostupnost živin, vodní režim a tím i složení rostlinných společenstev. Význam geologického podloží pro rozšíření rostlin přitom nespočívá pouze v jeho chemickém složení, ale také v jeho vlivu na fyzikální vlastnosti a rychlost vzniku půd. Specializované druhy vyžadující specifické půdní vlastnosti tak mohou být v prostoru rozmístěny velmi nepravidelně, ačkoli jsou ostatní environmentální faktory relativně homogenní @parisod2022plantspeciation. Zároveň může geologická heterogenita vytvářet podmínky pro ekologickou diferenciaci populací a dlouhodobé přetrvávání specifických rostlinných společenstev @rahbek_2019_MGH @reihl_2019_MGH.

Geologická heterogenita může hrát významnou roli také v evoluční diferenciaci horských rostlin @smycka2022tempo. Adaptace na odlišné substráty může přispívat ke vzniku reprodukční izolace i mezi geograficky blízkými populacemi @parisod2022plantspeciation. #cite(<smycka2022tempo>, form: "prose") na základě fylogenomické analýzy šesti evolučních linií evropských horských rostlin ukázali, že vedle geografické divergence byla s diverzifikací druhů významně spojena také změna preferovaného typu geologického podloží, zatímco diferenciace podél výškového gradientu hrála roli menší. Geologické podloží tak může představovat nejen faktor omezující aktuální rozšíření jednotlivých druhů, ale také dlouhodobě stabilní environmentální gradient, podél něhož dochází k ekologické a evoluční diferenciaci rostlinných linií @smycka2022tempo.

=== Vegetace a lidská činnost

#v(7pt)

Dostupnost stanovišť pro horské rostliny není podmíněna pouze klimatem a geologickým podložím, ale také strukturou okolní vegetace. Zásadní význam má zejména dlouhodobý vývoj lesní vegetace a změny horní hranice lesa, které mají přímou souvislost i s glaciálními oscilacemi diskutovanými v @chap:glacial. V průběhu postglaciálu se s oteplováním postupně měnilo výškové rozložení lesní vegetace, což mohlo ovlivňovat rozsah otevřených stanovišť dostupných chladnomilným a světlomilným druhům @birks2008alpines. Tyto změny však neprobíhaly všude stejně, protože skutečnou podobu vegetace ovlivňovaly vedle klimatu také reliéf, půdní podmínky a lokální disturbance @birks2008alpines.

Do vývoje horské vegetace zároveň dlouhodobě zasahoval člověk, především prostřednictvím pastevectví, odlesňování a využívání horských travinných porostů @tasser2002impactlanduse. Tyto činnosti mohly v některých oblastech rozšiřovat bezlesí pod přirozenou horní hranicí lesa a vytvářet či udržovat otevřená stanoviště @gehrigfasel2007treeline. Vliv dlouhodobého hospodaření se přitom neomezoval pouze na rozsah bezlesí, ale mohl ovlivňovat také strukturu vegetace a druhové složení rostlinných společenstev. Pastva a pravidelné kosení omezují zarůstání konkurenčně silnějšími druhy a udržují stanoviště vhodná pro rostliny otevřených travinných porostů @tasser2002impactlanduse. Naopak intenzifikace hospodaření i jeho úplné opuštění mohou vést ke změnám druhového složení a úbytku některých charakteristických druhů. #cite(<tasser2002impactlanduse>, form: "prose") například při studiu subalpinské a alpinské vegetace v Jižním Tyrolsku doložili, že změny způsobu využívání půdy významně ovlivňovaly složení vegetace a že intenzifikace i opuštění extenzivně obhospodařovaných stanovišť byly spojeny s poklesem druhové bohatosti.

Rozlišení klimaticky a antropogenně podmíněných změn vegetace je zvlášť důležité při hodnocení vývoje horní hranice lesa. #cite(<gehrigfasel2007treeline>, form: "prose") při analýze změn lesního pokryvu ve švýcarských Alpách zjistili, že většina nově zalesněných ploch vznikla zarůstáním dříve otevřených stanovišť, zatímco skutečný výškový posun horní hranice lesa představoval pouze menší část zaznamenaných změn. Samotné rozšiřování lesa proto nelze automaticky přisuzovat klimatickému oteplování, ale v současné době je s větší pravděpodobností způsobováno ústupem tradičních forem hospodaření ‒ zejména pastvy a kosení. Z hlediska rozšíření horských rostlin přitom mohou být změny vegetačního pokryvu kritické, protože zarůstání otevřených stanovišť mění světelné podmínky a konkurenční vztahy mezi rostlinami @tasser2002impactlanduse.

== Balkánský poloostrov a balkánské alpinum

#v(7pt)

Balkánský poloostrov je území v jihovýchodní Evropě ležící jižně od linie řek Soča, Sáva, Dunaj a mezi Jaderským, Jónským, Egejským a Černým mořem. Horské systémy západní části poloostrova tvoří především Dinaridy, které z jihu navazují na Julské Alpy a pokračují přes Slovinsko, Chorvatsko, Bosnu a Hercegovinu a Černou Horu do severní Albánie @ager_geology_1980. Nejvyšším bodem Dinarid je Maja e Jezercës dosahující výšky 2694 m n. m. Směrem k jihovýchodu na Dinaridy navazují Albanidy a Helenidy, jejichž součástí jsou mimo jiné pohoří Šar planina a Pindos. Tyto systémy společně vytvářejí téměř souvislý horský oblouk táhnoucí se podél západního okraje poloostrova k Egejskému moři @ager_geology_1980.

Současná podoba geologické skladby balkánských hor byla primárně utvářena alpinskou orogenezí. Okrajové části Dinarid jsou charakteristické mocnými vrstvami druhohorních vápenců a dolomitů, na nichž se vyvinul výrazný krasový reliéf. Vedle karbonátových hornin se však ve vnitřních i okrajových částech Dinarid nalézají také flyšové sedimenty, metamorfované horniny a granitové či vulkanické komplexy menšího rozsahu @ager_geology_1980. Jižněji položené Albanidy a Helenidy jsou geologicky pestřejší a zahrnují střídání karbonátových příkrovů, flyšových pánví, rozsáhlých ofiolitových komplexů a krystalinických jednotek @ager_geology_1980.

Význam členitého krasového reliéfu pro diverzitu západobalkánské flóry dokládá výzkum horského komplexu Prenj–Čvrsnica–Čabulja na jihu Bosny a Hercegoviny. Na území o rozloze přibližně 1000 km² zde bylo zaznamenáno více než 2500 druhů cévnatých rostlin, včetně téměř 450 endemických a reliktních druhů. Nejvyšší diverzita vegetace byla přitom zjištěna na stanovištích přímo navázaných na karbonátové podloží, zejména ve skalních štěrbinách a vápencových sutích @Redžić_Barudanović_Trakić_Kulijer_2011. Kromě vysoké diverzity na karbonátech dokládá důležitost geologické heterogenity také vysoký počet endemických rostlin vázaných na ultrabazické substráty @stevanovic2003serpentine. Rozsáhlé výskyty serpentinitů, rozšířené zejména v centrálních horských oblastech Balkánu, vytvářejí specifická stanoviště, která se svými edafickými podmínkami výrazně odlišují od okolních karbonátových a silikátových oblastí. #cite(<stevanovic2003serpentine>, form: "prose") ve své práci identifikovali přibližně 335 balkánských endemických taxonů rostoucích na serpentinitovém podloží, z nichž 123 bylo hodnoceno jako obligátně vázaných na tento substrát. Významná centra jejich diverzity se nacházejí v severní Albánii, jihozápadním Srbsku a severozápadním Řecku.

//

Klima Balkánského poloostrova má přechodný charakter mezi mediteránními podmínkami na jihozápadě a temperátním klimatem v severních a vnitrozemských oblastech. Jižní a přímořské části se vyznačují teplými suchými léty, přičemž většina srážek připadá na chladnější zimní období. Oproti tomu směrem do vnitrozemí narůstá kontinentalita, zimní teploty klesají a větší část srážek připadá na vegetační období @kostopoulou2009evaluation. Ačkoli se tento klimatický trend silně projevuje v nižších polohách, výrazné regionální rozdíly ve srážkových poměrech jsou podmíněny také orografickým působením Dinarid, které představují bariéru pro vlhké vzduchové hmoty přicházející od Jaderského moře @peneva2023mediterranean. Na návětrných svazích pobřežních pohoří tak mohou vznikat oblasti s mimořádně vysokými srážkovými úhrny. Na příklad v lokalitě Crkvice na úpatí pohoří Orjen v Černé Hoře dosahují průměrné roční úhrny více než 4600 mm, zatímco ve vnitrozemských oblastech severovýchodně od Dinarid jsou srážkové úhrny výrazně nižší @micic2023rainfall.

Z hlediska budoucí perspektivy je balkánské alpinum silně ohrožené probíhající změnou klimatu @IPCC_2023. V odborné obci panuje obecná shoda, že současný trend může vést k elevačnímu posunu klimatických zón a návaznému zmenšení rozlohy (sub)alpinských biotopů @theurillat1998sensitivity @IPCC_2023. Taková změna by vedla k ohrožení druhů se slabou migrační schopností a druhů vyskytujících se v oblastech, kde již není možné migrovat do vyšších nadmořských výšek @theurillat1998sensitivity. V Dinaridech a dalších balkánských pohořích může být tento problém aktuálnější než ve vysokých Alpách, jelikož balkánské horské masivy dosahují nižších nadmořských výšek a fyzická hranice potenciálního elevačního posunu je umístěna níže. Za příklad mohou posloužit modely pro druh _Cerastium dinaricum_, které predikují ztrátu 73 % současné rozlohy vhodných stanovišť do roku 2080 @kutnjak2014escaping.

=== Flora balkánského vysokohoří

#v(7pt)

Současné rozšíření alpinského bezlesí západní části Balkánského poloostrova je rozděleno do izolovaných ostrovů přirozeně bezlesé vegetace, přičemž se nachází pouze v nejvyšších částech jednotlivých horských masivů. Jeho významnější oblasti se nacházejí zejména v Dinaridech v pohoří Vranica, Durmitor a Prokletije, dále v soustavě Šar planina–Korab–Pindos @stevanovic2009distribution. Prostorový rozsah a výšková poloha alpina se mezi těmito oblastmi liší v závislosti na regionálních klimatických podmínkách, vzdálenosti od moře i historii hospodaření @brandes2024timberlines.

Zvláštní význam pro současnou podobu balkánské horské flóry měly klimatické oscilace kvartéru. Balkánský poloostrov představuje jedno z hlavních evropských center rostlinné diverzity a endemismu a současně významnou oblast dlouhodobého přežívání rostlinných linií během kvartérních klimatických změn @spaniel2022plant. Vysoká topografická a geologická heterogenita zde spolu s prostorově nerovnoměrným rozsahem zalednění vytvářela podmínky pro přetrvávání a diferenciaci populací @spaniel2022plant, ačkoli některé části Dinarid byly v průběhu pleistocénu zaledněny značně rozsáhle @Hughes_2011_glacial_history_dinaric. Nejrozsáhlejší zalednění proběhla během středního pleistocénu, pravděpodobně v období MIS 12, kdy souvislé ledovcové čepice pokrývaly přibližně 1500 km² v oblasti Durmitoru, Sinjajeviny a přilehlých horských masivů. Během mladší fáze středního pleistocénu, odpovídající MIS 6, se rozsah zalednění zmenšil přibližně na 720 km², zatímco během posledního glaciálního cyklu byly v této oblasti rekonstruovány převážně karové a údolní ledovce o celkové rozloze přibližně 49 km² @Hughes_2011_glacial_history_dinaric. Ačkoli během LGM (poslední glaciální maximum) nebylo zalednění příliš rozsáhlé, pravděpodobně došlo k celkovému posunu vegetačních stupňů směrem do nižších nadmořských výšek @spaniel2022plant a některé alpinské druhy mohly sestupovat na úpatí hor a do okolní otevřené periglaciální krajiny, kde se nacházely klimatické podmínky podobné dnešnímu alpinu @birks2008alpines @spaniel2022plant. Část populací vysokohorských rostlin však pravděpodobně přežívala také ve vyšších polohách na nezaledněných stanovištích @Hughes_2011_glacial_history_dinaric @spaniel2022plant.

Příkladem historické izolace balkánských horských rostlin může být druh _Edraianthus graminifolius_, u něhož byly identifikovány výrazně diferencované genetické skupiny, jejichž prostorové uspořádání naznačuje dlouhodobé omezení genového toku a význam lokálních refugií během teplejších klimatických období pleistocénu @Surina_2014_Edraianthus. Obdobný scénář ilustruje studie na balkánském horském endemitu _Campanula orbelica_, který roste v alpinských trávnících na silikátovém podloží @ronikier2023high. U tohoto druh byly rozlišeny tři geograficky odlišné genetické linie: v pohoří Pirin, v Rile a dalších východobalkánských masivech a v západněji položených pohořích Šar planina a Korabh. Projekce modelu rozšíření druhu do posledního glaciálního maxima ukázala rozšíření vhodných podmínek do nižších poloh a možné propojení dnešních areálů na Rile a Pirinu, nikoli však vznik souvislého areálu napříč celým Balkánem @ronikier2023high. Obdobná fylogeografická disjunkce byla zjištěna u západobalkánského endemitu _Cerastium dinaricum_, jehož současné rozšíření tvoří několik malých a navzájem izolovaných populací v Dinaridech @kutnjak2014escaping. Tyto populace se dělí do dvou diferencovaných skupin, přičemž populace v jihovýchodní části areálu se dále dělí do několika menších genetických skupin. Současná fragmentace tohoto druhu je pravděpodobně výsledkem opakovaných výškových posunů areálu a jeho stažení do nejvyšších poloh během holocénního oteplování @kutnjak2014escaping. Tyto příklady ukazují, že současné ostrůvkovité rozšíření balkánských alpinských rostlin není pouze důsledkem dnešních ekologických podmínek, ale nemalou roli hrají také pleistocénní klimatické oscilace, jejichž vliv byl mezi jednotlivými druhy a pohořími rozdílný. Studium historické dynamiky potenciálně vhodných stanovišť tak může přispět k lepšímu porozumění rozšíření balkánských alipnských rostlin.

Vedle studií zaměřených na historickou diferenciaci jednotlivých druhů lze vztahy mezi endemismem a environmentálními podmínkami sledovat také na úrovni celých rostlinných společenstev. #cite(<hajek2026fen>, form: "prose") analyzovali rozložení diverzity balkánských endemických rostlin vysokohorských slatinišť na základě 410 fytocenologických snímků z devíti států Balkánu a přilehlých jižních Karpat, přičemž identifikovali dvě významná centra endemismu slatinné vegetace, soustředěná především do oblasti pohoří Rila a Korab. Druhové složení endemitů přitom vykazovalo výrazný východozápadní geografický gradient, který odpovídal rozdílům v historických klimatických podmínkách @hajek2026fen. Druhová bohatost úzce rozšířených endemitů byla pozitivně asociována zejména se zvýšenými srážkami během interstadiálu Bølling–Allerød a s podmínkami vlhké tundry během glaciálního období, zatímco současné klimatické, edafické a topografické faktory měly výraznější význam na rozložení diverzity neendemických skupin rostlin @hajek2026fen. Tato studie tak naznačuje, že současná prostorová distribuce endemismu může odrážet historické klimatické podmínky lépe než současné environmentální faktory.

Vedle geologických a klimatických podmínek se na současné podobě balkánské horské vegetace významně podílela také lidská činnost. Tradiční využívání horských travinných porostů, zejména sezonní pastvou, mohlo na Balkáně dlouhodobě udržovat rozsáhlé plochy otevřené vegetace pod přirozenou horní hranicí lesa. Význam tohoto procesu dokládají studie z řeckých pohoří Vermio a Ziria. #cite(<sidiropoulou2022grazing>, form: "prose") porovnávali vývoj subalpinských trávníků v těchto pohořích v období mezi lety 1945 a 2020. V obou oblastech zjistili úbytek otevřených travinných stanovišť o cca 20 %, avšak mechanismy jejich změn se lišily. V pohoří Vermio souviselo rozšiřování lesa především s ústupem tradiční sezonní pastvy, zatímco v pohoří Ziria se výrazněji projevoval výškový posun horní hranice lesa spojovaný s oteplováním @sidiropoulou2022grazing. Ačkoli je antropogenní ovlivnění horské vegetace předpokládatelné, není možné považovat tento proces za prostorově jednotný. Pylové, makrozbytkové a uhlíkové analýzy z lokality Crveni Potok v pohoří Tara v Srbsku například doložily dlouhodobé přetrvávání vysokého podílu lesního pokryvu během holocénu, přestože v řadě jiných evropských oblastí došlo v této době k rozsáhlému antropogennímu odlesňování @finsinger2017crveni.

Současné rozšíření západobalkánských horských rostlin je tak výsledkem souběžného působení řady environmentálních, biotických a historických faktorů. Vedle současných podmínek prostředí se na podobě jejich areálů podílely také historické klimatické oscilace, geografická izolace a druhově specifické možnosti migrace a dlouhodobého přežívání populací @spaniel2022plant @soberon2005interpretation. Jedním z nástrojů, který umožňuje zkoumat rozšíření druhů v souvislosti s podmínkami prostředí, jsou modely rozšíření druhů (SDM). Jejich prostřednictvím lze charakterizovat ekologické nároky jednotlivých druhů, identifikovat potenciálně vhodná stanoviště a studovat rozšíření těchto stanovišť v prostoru @guisan2000predictive @elith2009SDM. Nemalým benefitem SDM je možnost odvozené vztahy projektovat do odlišných environmentálních podmínek a zkoumat, jak se mohlo prostorové rozložení vhodných stanovišť měnit během minulosti a jak by se mohlo vyvíjet v důsledku budoucích změn prostředí @elith2009SDM.

== Teoretická východiska modelování rozšíření vhodných stanovišť

#v(7pt)

Ekologickým východiskem těchto modelů je koncept ekologické niky _sensu_ Hutchinson @hutchinson1957concluding. V tomto pojetí lze niku chápat jako mnohorozměrný environmentální prostor zahrnující podmínky a zdroje vhodné pro dlouhodobé přetrvávání populace/*, avšak nikoli bez výjimky*/. Pozorované rozšíření druhu /*totiž*/ ale nemusí přesně odpovídat rozsahu environmentálních podmínek, které jsou pro daný druh limitující. Z části své _fundamentální_ niky ‒ rozsahu podmínek prostředí daný druh fyziologicky limitujících ‒ může být vyloučen biotickými interakcemi, případně v ní může absentovat v důsledku omezené disperze nebo historických událostí @pulliam @soberon2005interpretation. V opačném případě může být druh přítomen i v podmínkách, které se s jeho fundamentální nikou neshodují, například díky imigraci ze zdrojových populací (_source-sink_ dynamika @pulliam1988sources). Výstupy z tradičních SDM proto téměř nikdy nelze interpretovat jako fundamentální niku druhu v kompletní podobě, ale spíše jako empirický odhad environmentální niky získaný porovnáním zaznamenaných výskytů s podmínkami dostupnými v rámci studovaného území v daném čase @guisan2000predictive @peterson2012species. Zároveň tradiční korelativní SDM modely pracují s implicitním předpokladem, že pozorované rozšíření druhu je v rovnováze s podmínkami prostředí, tedy že druh obsazuje většinu pro něj dostupných vhodných stanovišť a naopak převážně chybí tam, kde vhodné podmínky realizovány nejsou @guisan2000equilibrium.

Z koncepčního hlediska jsou modely SDM postaveny na předpokladu Hutchinsonovy duality @hutchinson_duality, podle níž každá lokalita v geografickém prostoru odpovídá určitému bodu v mnohorozměrném environmentálním prostoru, a zároveň stejná kombinace environmentálních podmínek může být zastoupena na více geograficky oddělených lokalitách. Díky tomuto předpokladu je možné vztahy mezi prostředím a výskytem druhu, odvozené v rámci modelovacího procesu SDM, projektovat v prostoru na lokality, které nebyly součástí trénovací části modelování. Tímto projektováním odvozených vztahů mezi druhem a prostředím vznikají souvislé mapy potenciálně vhodných stanovišť @elith2009SDM. Kromě interpolování vztahů druhu a prostředí v prostoru a na současných podmínkách prostředí, je teoreticky možné projektovat odvozené závislosti i v čase. Hlavním předpokladem pro takovou projekci je niková konzervativnost (_niche conservatism_), tedy že nároky druhu na podmínky prostředí jsou v čase konstantní @niche_conservatism @pearman2008niche.

== Princip SDM

#v(7pt)

Jak bylo již naznačeno výše, modely rozšíření druhů popisují vztah mezi pozorovaným výskytem druhu a podmínkami prostředí na známých lokalitách. Odhadnutý vztah je následně možné promítnout do geografického prostoru a vymezit oblasti s podobnými environmentálními podmínkami těm, na nichž byl druh zaznamenán. Výstupem je spojitá mapa potenciální vhodnosti stanovišť, kterou je však nutné interpretovat v kontextu použitých dat a dalších modelovacích parametrů @guisan2000predictive @elith2009SDM.

Do modelů SDM vstupují dva základní typy dat (viz @fig:schema_sdm*(a)*). Prvním jsou georeferencované záznamy o výskytu druhu. V ideálním případě jsou dostupné jak záznamy o přítomnosti druhu (_presence_), tak záznamy o jeho nepřítomnosti (_absence_). Vzhledem k tomu, že výskytová data často pocházejí ze zdrojů, které systematicky nezaznamenávají nepřítomnost druhů, je nutné chybějící absenční informaci nahradit jiným způsobem. Jednou z možností je generování _pseudoabsencí_, tedy bodů, které do modelu vstupují jako absenční záznamy, ačkoli na těchto lokalitách nebyla nepřítomnost druhu empiricky ověřena. Odlišným přístupem je využití pozaďových bodů (_background points_), jejichž účelem není reprezentovat nepřítomnost druhu, ale charakterizovat spektrum dostupných environmentálních podmínek ve studované oblasti. Zatímco v prvním případě model odvozuje vztah druhu k prostředí na základě rozdílů mezi podmínkami na presenčních a absenčních lokalitách, ve druhém případě porovnává podmínky na presenčních lokalitách s podmínkami obecně dostupnými v rámci studovaného území @sillero2021common. Druhým typem vstupujících dat jsou environmentální prediktory, zpravidla reprezentované kontinuálními či kategoriálními rastrovými vrstvami klimatu, topografie a dalších faktorů. Modelovací algoritmus z těchto dat odhaduje funkce odpovědi druhu na jednotlivé environmentální faktory, které je následně možné projektovat zpět do geografického prostoru @elith2009SDM.

#figure(
  image("obj/pic/sdm_schema_CZ.png", width: 80%),
  caption: [Schématické znázornění modelovacího procesu SDM. *(a)* Do modelu vstupují výskytová data v podobě georeferencovaných bodů a rastrové prediktory představující variabilitu environmentálních podmínek v prostoru. *(b)* Z kombinací prediktorů asociovaných s presencí/absencí druhu je vypočtena odpověď druhu na měnící se podmínky prostředí. *(c)* Odvozené vztahy je možné vykreslit v environmentálním prostoru a *(d)* projektovat do prostoru geografického. Schéma upraveno podle #cite(<soley_2024_TOPTENHAZARDS>, form: "prose")]
) <fig:schema_sdm>

Před samotným modelováním je vždy nutné učinit několik zásadních rozhodnutí, která silně ovlivňují výstupy modelů i jejich interpretaci. Jedním z nich je volba prostorového měřítka, tedy velikosti základní prostorové jednotky analýzy, tzv. _grain_. Vhodně zvolené měřítko musí odpovídat přesnosti lokalizace výskytových záznamů, prostorovému rozlišení prediktorů a škále, na níž daný organismus na konkrétní faktory prostředí reaguje @levin1992problem. Zatímco klima obvykle vymezuje rozšíření na širších měřítkách, topografie, vegetační struktura nebo půdní faktory mohou určovat vhodnost stanoviště na podstatně jemnější úrovni. Změna měřítka modelu tak může měnit zachycenou variabilitu prostředí, tvar odhadovaných vztahů i celkovou predikční výkonnost modelu @moudry2023scale.

Dalším ze zásadních rozhodnutí je výběr prediktorů, který by měl vycházet z předem formulované ekologické hypotézy. V tomto kontextu je důležité uvědomnění, jak jednotlivé faktory prostředí působí na přežívání populací daného druhu. Nepřímé prediktory, jako jsou nadmořská výška nebo poloha ve svahu, mohou sice být v modelu velmi úspěšné, ale jejich konkrétní biologický význam může být jenom složitě interpretovatelný. Naopak přímé prediktory, reprezentující faktory prostředí s biologicky vysvětlitelným vlivem (např. dostupnost vody, _growing degree days_, limitující teploty), jsou většinou hůře dostupné v kontinuálním pokrytí prostoru, avšak poskytují lepší interpretovatelnost @guisan2000predictive @austin2002spatial. Volba prediktorů by tedy měla být podmíněna několika souběžnými kritérii: (i) účelu modelování, tedy zda jde o co nejvěrohodnější vystižení současného stavu a prostorovou predikci vhodnosti habitatů, či o přenositelnost modelu do jiných environmentálních podmínek a osvětlení rozdílů mezi současným versus minulým/budoucím rozšířením @merow2014we, pak (ii) jak působí jednotlivé prediktory na rozšíření druhu a jakým způsobem interpretovat odvozené vztahy, aby nedocházelo ke kořistění ekologie @houlahan2017priority a (iii) v neposlední řadě jaké jsou statistické vztahy mezi prediktory. V závislosti na účelu modelování tak může být upřednostněna buď predikční výkonnost, či ekologická interpretovatelnost odvozených vztahů. V této práci jsou sledovány oba cíle: vedle tvorby prostorových projekcí potenciálně vhodných stanovišť je pozornost věnována také vztahům mezi výskytem studovaných druhů a jednotlivými environmentálními prediktory. Pro časové projekce je navíc důležitá přenositelnost těchto vztahů do jiných časových rámců a tím pádem i přenositelnost samotných prediktorů v čase.

== Dosavadní využití SDM v alpinském prostředí

#v(7pt)

Navzdory zmíněným interpretačním omezením mají modely rozšíření vhodných stanovišť široké využití v základním i aplikovaném výzkumu. Mezi nejčastější využití patří snahy o popis vztahu mezi druhem a environmentálními gradienty, identifikace potenciálně vhodných stanovišť v prostoru (např. #cite(<mccune_2016_SDM_rare>, form: "prose")), podpora plánování územní ochrany včetně hodnocení hrozeb spojených s invazemi druhů @elith2009SDM. Nemalá pozornost je také věnována jejich využití při studiu historických změn areálů (např. #cite(<svenning_LGM_modelling>, form: "prose")) a při odhadu možných dopadů probíhající změny klimatu (např. #cite(<salako2019predicting>, form: "prose"), #cite(<randin2009climate>, form: "prose")). Modely SDM tak mohou sloužit nejen k ověřování předem formulovaných ekologických hypotéz, ale také k explorativnímu studiu vztahů mezi druhy a prostředím. Interpretace odvozených vztahů však musí zohledňovat ekologickou relevanci použitých prediktorů a omezení vstupních dat @austin2002spatial.

V kontextu vysokohorského prostředí představují modely SDM užitečnou studijní metodu. Plné terénní zmapování areálů alpinských rostlin je obtížné, jelikož jsou vysokohorská stanoviště prostorově izolovaná a obtížně přístupná. Modely SDM tak umožňují doplnit bodové znalosti výskytu o souvislý odhad prostorového rozložení vhodných stanovišť a současně kvantifikovat vztahy mezi výskytem druhu a jednotlivými gradienty prostředí @guisan1998predicting. Ve vysokohorském prostředí bývají modely SDM užívány i k dalším výše zmíněným účelům. Predikované mapy vhodnosti umožňují vybrat lokality, na nichž je vyšší pravděpodobnost nalezení dosud neznámých populací, což může u vzácných druhů výrazně zvýšit efektivitu terénních prací. Takto nově získaná data navíc mohou zpětně sloužit ke zpřesnění výchozího modelu @guisan2006using. Mimo terénního průzkumu samotného mohou výstupy z SDM sloužit jako podklady k plánování územní ochrany. Zároveň je také možné posoudit, zda současná síť chráněných území zachová vhodná stanoviště také při očekávaném posunu areálů @chauvier2024transnational.

Další významnou oblastí využití SDM u alpinských rostlin jsou projekce potenciálně vhodných stanovišť do minulých podmínek prostředí. Tyto studie se zpravidla soustřeďují na období od posledního glaciálního maxima po současnost a jejich cílem je rekonstruovat změny rozsahu a polohy vhodných stanovišť nebo identifikovat oblasti, které mohly během klimaticky nepříznivých období fungovat jako refugia. #cite(<patsiou2014topo>, form: "prose") například pomocí SDM modelů postavených na podrobných topoklimatických datech ukázali, že druh _Saxifraga florulenta_ mohl během posledních 21k let přežívat v lokálních mikrorefugiích, jejichž podmínky umožňovaly přežívání populací navzdory nepříznivému regionálnímu klimatu. Podobně model pro _Edraianthus tenuifolius_ ze západního Balkánu identifikoval během posledního glaciálního maxima dvě oddělené oblasti vhodného prostředí, které odpovídaly prostorové struktuře zjištěné nezávislými morfologickými a fylogeografickými analýzami @glasnovic2018understanding.

Projekce do budoucnosti jsou naproti tomu využívány především k odhadu dopadů klimatické změny na dostupnost vhodných stanovišť. Dosavadní studie evropské horské flóry předpovídají u mnoha druhů zmenšování a fragmentaci klimaticky vhodného území a jeho přesun směrem do vyšších nadmořských výšek, přičemž rozsah očekávaných změn se liší mezi druhy, pohořími i klimatickými scénáři @engler2011. Zároveň se ukazuje, že modely s jemným prostorovým rozlišením zpravidla zachycují více lokálně stabilních stanovišť než modely hrubšího měřítka. Modely v rozlišení 10' obvykle predikují jejich úplnou ztrátu @randin2009climate. Stejně tak jemné modely častěji predikují složitější kombinace úbytku, přetrvávání a vzniku nových potenciálně vhodných lokalit @rota2022topography.

== Specifika SDM v alpinském prostředí

#v(7pt)

Stejná prostorová heterogenita, která činí horské oblasti zajímavými z hlediska druhové bohatosti a endemismu, však zároveň komplikuje modelování rozšíření rostlinných druhů. Zatímco výskyt konkrétního druhu může záviset na podmínkách jednotlivých mikrostanovišť, environmentální prediktory dostupné zpravidla v globálním měřítku zachycují variabilitu prostředí v hrubším prostorovém rozlišení. Tato neshoda mezi měřítkem ekologických vztahů a rozlišením vstupních dat může vést ke ztrátě informace o vzácných kombinacích environmentálních podmínek a ovlivňovat výsledné odhady vhodnosti stanovišť @moudry2023scale. Dalším významným omezením je dostupnost kvalitních výskytových dat. Izolovaná a obtížně přístupná vysokohorská stanoviště bývají nedostatečně prozkoumaná, přičemž malé a prostorově nerovnoměrně rozmístěné soubory pozorování mohou snižovat spolehlivost odvozených vztahů @wisz2008effects. Při modelování rozšíření horských rostlin je proto zásadní věnovat pozornost zmíněným omezením @guisan1998predicting.

=== Rozlišení dat

#v(7pt)

Klíčovým problémem při modelování v horských oblastech je volba výše zmíněného rozlišení vstupních dat, tedy hlavně prostorové velikosti jednotky, pro niž je výskyt druhu a hodnota environmentálního prediktoru reprezentována jediným údajem (_grain_). Jednotlivé faktory prostředí přitom ovlivňují rozšíření vhodných stanovišť na různých prostorových škálách: regionální klima zpravidla vymezuje širší hranice areálu, zatímco topografie rozhoduje o vhodnosti konkrétních stanovišť uvnitř pohoří. Při použití příliš hrubého rastru jsou tyto lokální rozdíly zprůměrovány, čímž mohou být potlačeny vzácné kombinace podmínek důležité zejména pro úzce specializované druhy @elith2009SDM @moudry2023scale.

/*
Stejná prostorová heterogenita, která činí horské oblasti zajímavými z hlediska endemismu a druhové bohatosti, však komplikuje zachycení vztahů mezi druhem a prostředím. Významnou vlastností vstupních dat je jejich zrnitost, kdy v rámci zjednodušení (a nedostupnosti skutečných hodnot) uchováváme pro větší plochu stejnou informaci. Neexistuje přitom jediné univerzálně optimální rozlišení, na jehož úrovni by druh na podmínky prostředí reagoval. Na příklad zatímco regionální klima omezuje rozšíření především na větších škálách, v rámci jednotlivých pohoří mohou vznikat vlivem topografie mikrostanovištní podmínky úspěšně potlačující regionální klimatické poměry @rota2022topography.
*/

Změna zrnitosti navíc neovlivňuje pouze prostorové vykreslení výsledku, ale také samotné vztahy odhadované modelem. #cite(<connor2018effects>, form: "prose") ve studii postavené na modelování virtuálních druhů s předem známými křivkami odpovědí zjistili, že modely dosahovaly nejlepších výsledků zpravidla při rozlišení odpovídajícím měřítku, na němž byl vztah definován. S rostoucí velikostí buněk se měnila relativní důležitost prediktorů, význam nadmořské výšky rostl, zatímco význam orientace svahu klesal. Modely na hrubších měřítcích než na kterých probíhal "skutečný" vztah druhu k prostředí současně výrazně nadhodnocovaly rozlohu vhodného prostředí, v krajním případě téměř čtrnáctinásobně. Tyto výsledky ukazují, že modely postavené na hrubých škálách (a tím pádem na homogenizovanějším prostředí) a s přijatelnou diskriminační schopností nemusí správně zachycovat prostorový rozsah ani strukturu a tvar ekologických vztahů.

Z toho však nevyplývá, že nejjemnější dostupné rozlišení je vždy nejvhodnější. Je třeba rozlišovat mezi nominální velikostí rastrové buňky a skutečným prostorovým informačním obsahem prediktoru. Řada globálních klimatických a půdních vrstev nepředstavuje přímé měření v každé buňce, ale prostorový model vytvořený interpolací určitého počtu bodových měření za pomoci topografie a dalších kovariát (např. #cite(<chelsa_bioclim_model>, form: "prose")). Jejich přesnost je přímo ovlivněna hustotou a rozmístěním měřicích stanic, použitou interpolační metodou a schopností modelu zachytit lokální podmínky. V členitém horském terénu navíc standardní meteorologická měření často nereprezentují mikroklima skutečně působící na rostliny @guisan2000predictive. Převzorkování takové vrstvy do jemnějšího rastru ‒ na příklad jak jsem provedl v této práci ‒ nevytváří novou informaci, ale pouze prostorově zjemňuje již modelovaný odhad. Naproti tomu data dálkového průzkumu Země, letecké snímkování nebo LiDAR poskytují relativně přesné měření zemského povrchu, z něhož lze v jemném rozlišení odvodit proměnné typu digitální model reliéfu, strukturu vegetace, spektrální indexy či krajinný pokryv @leitao2019improving @schwager2021remote. V kontextu měřítka ‒ _grainu_ ‒ studie je také nutné uvažovat přesnost a prostorové rozlišení výskytových dat. Výsledky studií naznačují, že u druhů vázaných na vzácná nebo maloplošná stanoviště je vhodné upřednostnit jemnější prediktory i tehdy, jsou-li výskytová data dostupná v hrubším rozlišení, zatímco u druhů asociovaných s široce rozšířenými podmínkami mohou být dostačující i prediktory hrubší @simova2019fine. Dopady změny rozlišení je vhodné posuzovat _apriori_ pomocí prostorové autokorelace, případně podle měnícího se zastoupení úrovní faktorových prediktorů. Další cestou je zohlednění většího množství rozlišení v jednom modelu, což může zachytit působení různorodých procesů na odlišných prostorových škálách @lomba_2010. Na druhou stranu pozorované zvýšení predikční výkonnosti víceškálových modelů bývá zpravidla pouze mírné a užitečných výsledků lze dosáhnout i pomocí modelu v jediném měřítku @moudry2023scale.

=== Výskytová data

#v(7pt)

Pro studium areálů alpinských rostlin je dalším významným omezením dostupnost kvalitních výskytových dat. Velká část alpinských endemitů má přirozeně malý areál a malý počet populací, přičemž jejich stanoviště bývají izolovaná a obtížně přístupná @boucher2021discovery. Datové soubory jsou proto často tvořeny malým počtem přesně zaměřených terénních pozorování doplněných herbářovými nebo databázovými záznamy. Tyto zdroje mohou být nerovnoměrně rozmístěné ‒ soustředěné v blízkosti cest a známých botanických lokalit ‒ a mohou obsahovat rozdílnou polohovou nebo taxonomickou přesnost @kadmon2004roadsidebias. V západobalkánských horách je tento problém zvlášť relevantní, jelikož jsou mimo jiné v důsledku obtížné přístupnosti, politického a ekonomického vývoje obecně méně navštěvované botanickou komunitou @uotila2017fifty.

Malá velikost vzorku zvyšuje nejistotu parametrů a citlivost modelu na jednotlivá pozorování. Na příklad #cite(<wisz2008effects>, form: "prose") při porovnání dvanácti modelovacích metod zjistili, že s klesajícím počtem pozorování klesala průměrná predikční výkonnost a rostla variabilita výsledků mezi druhy a algoritmy. Výsledky modelů s počtem pozorování $"< 30"$ neposkytovaly u žádného z testovaných algoritmů konzistentní výsledky, přičemž problém se zesiloval s rostoucím počtem prediktorů. Autoři tento trend vysvětlují jako nemožnost omezeného souboru pozorování dostatečně reprezentovat odpověď druhu na prostředí. Jednou z možností, jak snížit riziko spojené s modelováním na malém souboru observačních dat, je kalibrování velkého množství jednoduchých modelů s pouze několika prediktory a následné vážené spojení jejich predikcí @lomba_2010 @breiner_2015.

Spolehlivost SDM v alpinském prostředí je tedy výsledkem společného působení ekologického měřítka studovaného druhu, velikosti _grain_ a kvality environmentálních prediktorů a přesnosti i reprezentativnosti výskytových dat. Jemné rozlišení může zachytit lokální gradienty a mikrorefugia, ale pouze tehdy, pokud mu odpovídá skutečný informační obsah vstupních prediktorových vrstev. Rozsah a kvalita souboru observačních dat zase přímo ovlivňuje, do jaké míry lze pomocí modelu popsat chování druhu na gradientech prostředí a jaká ze statistických technik je pro daná data nejvhodnější.

#pagebreak()

== Cíle práce

#v(7pt)

Tato práce se zaměřuje na západobalkánské horské rostliny _Gentiana dinarica_, _Gentiana tergestina_, _Primula kitaibeliana_, _Phyteuma orbiculare_, _Phyteuma pseudorbiculare_ a _Saxifraga blavii_. Hlavním cílem práce je pomocí modelů rozšíření vhodných stanovišť popsat vztahy mezi výskytem studovaných druhů a podmínkami prostředí a na jejich základě prozkoumat prostorovou a časovou dynamiku rozšíření potenciálně vhodných stanovišť. Zvláštní pozornost je věnována vlivu prostorového rozlišení na odvozené ekologické vztahy a výsledné projekce. Výstupy práce by měly přispět k lepšímu porozumění ekologickým nárokům studovaných druhů, historickým souvislostem jejich současného rozšíření a jejich možné reakci na budoucí klimatické změny.

#heading(level: 3, outlined: false, numbering: none)[Dílčí cíle práce]

#v(7pt)

#block(
  inset: (left: 20pt),
)[
  + Shromáždit a připravit výskytová data studovaných druhů a ekologicky relevantní environmentální prediktory.
  + Sestavit druhově specifické modely vhodnosti stanovišť v různých prostorových rozlišeních, porovnat jejich predikční výkonnost a posoudit vliv prostorového rozlišení na odvozené ekologické vztahy.
  + Vytvořit prostorové projekce potenciálně vhodných stanovišť v současnosti, minulosti a budoucnosti a posoudit míru environmentální extrapolace těchto projekcí.
  + Interpretovat odvozené ekologické vztahy a prostorové projekce v kontextu současných ekologických nároků studovaných druhů, historického vývoje jejich areálů a jejich možné reakce na budoucí klimatické změny.
  //+ Dodělat školu už konečně.
]

// # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - #
// metodika
#pagebreak()
= Metodika
== Prostorové vymezení práce

#v(7pt)

Studovaná oblast byla vymezena jediným polygonem o rozloze přibližně 296 tisíc km#super("2") (viz @fig:loc). Oblast zahrnuje západní Balkán od jižního Slovinska a severního Chorvatska po Albánii a severozápadní Řecko. Území plně zahrnuje pevninskou část Chorvatska, Bosny a Hercegoviny, Černé Hory, Kosova a Albánie. Centrum oblasti tvoří Dinárské Alpy a jejich jihovýchodní pokračování přes Prokletije, Šar planinu a Korab k severnímu a centrálnímu Pindu. Mimo oblast zůstávají Julské Alpy, východosrbská karpatsko-balkánská pohoří, bulharská pohoří Rila, Pirin a Rodopy.

/*
#grid(
  columns: (40%, 56%),
  column-gutter: 4%,
  [
    Studovaná oblast (viz @fig:aoi) byla vymezena jediným polygonem o rozloze přibližně 296 tisíc km#super("2"). Oblast zahrnuje západní Balkán od jižního Slovinska a severního Chorvatska po Albánii a severozápadní Řecko. Území plně zahrnuje pevninskou část Chorvatska, Bosny a Hercegoviny, Černé Hory, Kosova a Albánie. Centrum oblasti tvoří Dinárské Alpy a jejich jihovýchodní pokračování přes Prokletije, Šar planinu a Korab k severnímu a centrálnímu Pindu. Mimo oblast zůstávají Julské Alpy, východosrbská karpatsko-balkánská pohoří, bulharská pohoří Rila, Pirin a Rodopy.
  ],[
    #figure(
      image("obj/pic/aoi.png"),
      caption: [Prostorové vymezení práce. Černá linie představuje hranici oblasti, ve které byly provedeny terénní práce a pro kterou byly shromažďovány prediktory. Podklad: ®OpenTopoMap.]
    ) <fig:aoi>
  ]
)
*/

== Druhy rostlin

#v(7pt)

_Gentiana tergestina_ Beck. #linebreak()
_Gentiana tergestina_ je vytrvalá rostlina s nízkou, obvykle nevětvenou lodyhou zakončenou jedním sytě modrým květem. Listy jsou soustředěny především v přízemní růžici, lodyžní listy jsou menší a vyrůstají v 1-3 vstřícně uspořádaných párech (viz @fig:kytky *a*). Druh se vyskytuje převážně na subalpinských a alpinských loukách na vápenci. Těžiště rozšíření leží v horských oblastech Balkánského poloostrova, avšak druh je uváděn i mimo Balkán ze střední Itálie a Pyrenejí. @tutin_3 @josifovic_5 Přesné vymezení taxonu je dlouhodobě předmětem debat a v literatuře je možné se setkat i s označením _Gentiana verna_ subsp. _tergestina_. Molekulární studie však naznačují, že jde o dobře vymezený druh. @hammerli2007 /*@smycka2022tempo*/

_Gentiana dinarica_ Beck. #linebreak()
_Gentiana dinarica_ je vytrvalý zástupce rodu hořců (_Gentiana_) s přízemní růžicí široce eliptických listů a výraznými tmavěmodrými trubkovitými květy (viz @fig:kytky *b*). Ekologicky je vázána především na suché subalpinské a alpinské louky na vápencovém podloží. Vyskytuje se v horách západního Balkánu, avšak podobně jako u _G_. _tergestina_ se nejedná o čistě balkánský endemit, jelikož je jeho výskyt uváděn také ze střední Itálie a Pyrenejí. @tutin_3 @josifovic_5 @christe2014intraspecific

_Primula kitaibeliana_ Schott #linebreak()
_Primula kitaibeliana_ je vytrvalá rostlina z rodu prvosenek (_Primula_). Druh je endemický pro západní Balkán s disjunktním rozšířením v pohoří Velebit a v centrální části Bosny a Hercegoviny. Vytváří listovou růžici a krátkou lodyhu nesoucí růžové květy (viz @fig:kytky *c*). Roste na kamenitých pastvinách a ve skalních štěrbinách, převážně na vápencovém podloží. @zhang2004

_Phyteuma orbiculare_ L. #linebreak()
_Phyteuma orbiculare_ je vytrvalá bylina, charakteristická jednoduchou lodyhou a kulovitým květenstvím tvořeným modrými až tmavě fialovými květy (viz @fig:kytky *f*). Na rozdíl od balkánského druhu _P. pseudorbiculare_ jde o šířeji rozšířený evropský taxon. Ekologicky je spojen především s travinnými stanovišti, včetně subalpinských a alpinských trávníků. @tutin_4

_Phyteuma pseudorbiculare_ Pant. #linebreak()
_Phyteuma pseudorbiculare_ je vytrvalý balkánský endemit příbuzný široce rozšířenému druhu _P_. _orbiculare_ a sesterský druhu _P_. _sieberi_ @smycka2022tempo @schneeweiss2013. Od druhu _P_. _orbiculare_, se kterým se vyskytuje v rámci Balkánského poloostrova na podobných lokalitách, se odlišuje mimo jiné tvarem listů a velmi krátkými, případně zcela chybějícími řapíky (viz @fig:kytky *g*). Kvete sytě modrými květy a roste především na alpinských pastvinách, na bázemi bohatém podloží. @tutin_4 @josifovic_6

_Saxifraga blavii_ Beck. #linebreak()
_Saxifraga blavii_ je vytrvalá rostlina s obvykle větvenou lodyhou. Charakteristická je drobná přízemní růžice a olistěná žlaznatě chlupatá lodyha nesoucí větší množství bílých květů. Listy jsou podlouhlé a bývají zakončené třemi špičkami (viz @fig:kytky *d* & *e*). Druh je vázán na disturbovaná vysokohorská stanoviště, zejména skalky a sutě. Vyskytuje se výhradně v horách západního Balkánu. @tutin_1 @josifovic_4

#figure(
  image("obj/pic/kytky.png"),
  caption: [Studované druhy rostlin. *a*: _Gentiana tergestina_ Beck., *b*: _Gentiana dinarica_ Beck., *c*: _Primula kitaibeliana_ Schott., *d* & *e*: _Saxifraga blavii_ Beck., *f*: _Phyteuma orbiculare_ L. & *g*: _Phyteuma pseudorbiculare_ Pant. #linebreak() Foto *c* převzato od Felix Puff, *e* & *f* od Jana Smyčky, *a*, *b*, *d* & *g* autor.],
) <fig:kytky>

#pagebreak()
== Vstupní data

#v(7pt)

Následující kapitola je věnována rozboru dvou základních datových vstupů do modelování rozšíření vhodných stanovišť. Jsou to data o výskytech druhů (@chap:observ_methods) sloužící jako zdroj odhadu závislosti (a zároveň i zdroj odhadu výkonnosti) a prediktory (@chap:preds_methods) na základě jejichž variability jsou závislosti odvozovány.

=== Data o výskytech druhů <chap:observ_methods>

#v(7pt)

#[
  #set par(first-line-indent: 0pt)

  V rámci této práce byla využita pozorování druhů získaná ze dvou hlavních zdrojů:
  + terénní práce provedené za účelem sběru dat pro modelování rozšíření vhodných stanovišť
  + data z _Flora Croatica Database_ @flora_croatica_database.
]

==== Terénní sběr dat <chap:terrain_occur>

#v(7pt)

Hlavním zdrojem výskytových dat pro tuto práci byl vlastní terénní průzkum západobalkánských hor, realizovaný během čtyř terénních sezon v letech 2020–2023. Na sběru dat se podílelo celkem [[[počet]]] lidí, přičemž během pěti terénních expedic bylo navštíveno celkem 26 horských lokalit a získáno celkem 875 výskytových záznamů (viz @fig:loc). Terénní sběr dat byl od počátku koncipován přímo pro účely modelování rozšíření vhodných stanovišť, čemuž odpovídal způsob výběru lokalit i zaznamenávání výskytových dat. Na rozdíl od běžného floristického průzkumu jsme se proto soustředili také na sběr absenčních pozorování. Právě dostupnost explicitní absenční informace činí tento soubor výskytových dat zvláště cenným pro účely modelování SDM.

Terénní práce jsme směřovali především do horských oblastí nad 1700 m n. m., u nichž jsme na základě nadmořské výšky a charakteru prostředí předpokládali zastoupení alpinské vegetace. Při výběru jednotlivých lokalit a tras jsme usilovali o co nejširší pokrytí variability stanovištních podmínek v rámci studovaného území. Jednotlivé trasy jsme vedli směrem k vrcholovým partiím horských masivů ‒ pokud možno v severojižní orientaci ‒ s cílem zachytit variabilitu prostředí podél výškového gradientu a mezi svahy s odlišnou orientací. S ohledem na průchodnost horského terénu a snahu o co nejefektivnější využití času při terénních pracích jsme při plánování tras často využívali cest vyznačených v mapách.

Během průzkumu jsme zaznamenávali presenční body nalezených fokálních druhů a v případě, že se studované druhy podél trasy nevyskytovaly, také body absenční. Polohu jednotlivých záznamů jsme určovali pomocí GPS/*v mobilním zařízení v aplikaci QField*/ v souřadnicovém systému WGS 84 (EPSG:4326). U každého záznamu jsme kromě geografické polohy zaznamenávali identifikátor nálezu, název druhu, stručný popis lokality a datum sběru. V okolí přibližně 30 m od každého nálezu jsme kontrolovali přítomnost dalších fokálních druhů a při jejich nalezení jsme pro ně zaznamenávali samostatné presenční body. V úsecích, kde druh souvisle pokrýval delší část trasy, jsme body zapisovali přibližně po 100 m.

#figure(
  image("obj/pic/fieldwork_map.png"),
  caption: [Mapové zobrazení 26 navštívených lokalit v rámci terénních prací a rozsahu následných analýz. Černá linie představuje rozsah, pro který byly shromažďovány prediktorové podklady a následně vytvářeny projekce, bílé body reprezentují jednotlivé navštívené lokality. #linebreak()Podklad: ®OpenTopoMap.],
) <fig:loc>

==== Příprava výskytových dat <chap:get_occur_ready>

#v(7pt)

Výskytová data jsem před modelováním převedl do jednotné podoby a připravil samostatně pro jednotlivé modelované druhy. V prvním kroku jsem sjednotil názvy taxonů a odstranil nekonzistence vzniklé při zápisu terénních dat, jako na příklad překlepy a observační body s evidentně chybným prostorovým zaměřením. Pro každý fokální druh jsem následně vytvořil samostatnou vrstvu obsahující všechny dostupné presence a absence, přičemž za absence daného druhu jsem považoval globální absence (žádný z fokálních druhů se na lokalitě nevyskytuje) a presence jiných druhů (na lokalitě se vyskytuje druh X → absence pro všechny ostatní druhy). Terénní data druhů _Gentiana tergestina_ a _Primula kitaibeliana_ jsem rozšířil o externí nálezové záznamy z _Flora Croatica Database_ @flora_croatica_database, které nesly pouze informaci o přítomnosti. Tyto záznamy jsem proto do dat zahrnul až později a výhradně jako presence. Z databáze jsem vybral pouze pozorování georeferencovaná podle GPS.

Takto sestavené datové sady jsem následně porovnal s referenčními rastry prediktorů ve všech využitých prostorových rozlišeních. Na výskytová data jsem aplikoval filtr, jehož účelem bylo, aby pro každou buňku referenčního rastru, která se překrývá s výskytovými daty, byl zachován pouze jeden výskytový záznam. V případě, že do jedné buňky spadalo více observačních dat, upřednostňoval jsem presence před absencemi. Výsledkem byly sady výskytových dat ve stejném prostorovém rozlišení jako sady prediktorů, očištěné o nadbytečné absenční body (eventuelně očištěné i o body presenční, pokud spadalo více záznamů stejného druhu do identické rastrové buňky).

V dalším kroku jsem jednotlivým pozorováním přiřadil váhy, abych vyrovnal četnost presencí a absencí v jednotlivých modelech, zohlednil původ presenčních záznamů a také nejistotu ohledně spolehlivosti absenčních bodů (např. přehlédnutí jedince) @benkendorf_2023. Celková váha jsem rozdělil mezi presence a absence v poměru 1 : 1, takže obě třídy měly na fitování modelů stejný souhrnný vliv. U presenčních záznamů jsem dále zohlednil jejich zdroj @fletcher_2019 @zhang_2020. Presencím pocházejícím z provedených terénních prací jsem přidělil oproti záznamům databázovým dvojnásobnou váhu. Důvodem k tomuto rozhodnutí byl předpoklad, že terénní sběr byl ‒ na rozdíl od databázových položek ‒ proveden přímo za účelem této práce a lokality byly vybírány tak, aby došlo k co možná nejlepšímu pokrytí studované oblasti. Databázová data byla naopak lokalizována výhradně na území Chorvatska a sbírána podle neznámé metodiky v odlišném časovém rozmezí.

==== Prostorová autokorelace výskytových dat <chap:CV>

#v(7pt)

Pro hodnocení výkonu modelů jsem připravil prostorově oddělené cross-validační soubory výskytových dat (také _CV foldy_). Tento proces jsem provedl pro každou kombinaci druhu a prostorového rozlišení samostatně. Cílem tohoto dělení bylo omezit prostorovou autokorelaci výskytových dat a zamezit tak nadhodnocení predikční úspěšnosti. @dormann_2007 @bahn_2013 @roberts_2016 Nejprve jsem pomocí funkce _cv_spatial_autocor_ z balíčku _blockCV_ @blockCV odhadnul prostorovou autokorelaci výskytových dat. Na základě vypočteného dosahu jsem stanovil velikost prostorových bloků. Tyto bloky jsem následně přiřadil do cross-validačních foldů pomocí iterativního náhodného rozdělování tak, aby počet výskytových záznamů byl mezi foldy co nejvíce vyvážen. Druhou důležitou podmínkou bylo, aby v každém foldu byly pro daný druh jak presenční, tak absenční záznamy. Aby byly obě podmínky vyváženosti splněny, optimalizoval jsem konečný počet CV foldů pro každý druh zvlášť.

=== Prediktory <chap:preds_methods>

#v(7pt)

V rámci této práce jsem k trénování modelů rozšíření vhodných stanovišť využil prediktory z pěti základních skupin:
+ *klimatické* prediktory charakterizující na hrubém měřítku variabilitu teploty a srážek
+ *topografické* prediktory jejichž účelem je postihnout jemnější variabilitu mikrostanovišťních podmínek
+ *horninový* substrát sloužící jako základní charakteristika geologických poměrů na regionální úrovni, zároveň jde o prediktor, který na je rozdíl o půdních charakteristik možné využít při extrapolaci modelů v čase
+ *půdní* prediktory rozvíjejí informaci o půdních poměrech na úrovni lokalit a je možné považovat je za ekologicky relevantnější než samotný geologický substrát, ale zároveň nejsou vhodné pro extrapolaci modelu v čase @guisan2000predictive
+ *krajinný pokryv* klasifikuje povrch Země do základních formačních skupin a jako jediný prediktor přináší do modelů informaci, která je vzdáleně schopna charakterizovat biotické faktory, ale podobně jako půdní prediktory jej není možné přenášet v čase

==== Klimatické prediktory <chap:climate_pred>

#v(7pt)

Pro tuto práci jsem zvolil dataset CHELSA @chelsa_bioclim_model @chelsa_bioclim_data, a to především kvůli jeho vhodnosti pro modelování v topograficky členitých oblastech. @bobrowski_2017

Dataset CHELSA-BIOCLIM je globální klimatický dataset s vysokým prostorovým rozlišením 30 úhlových sekund (cca 1 km#super([2])). Vychází z hrubších klimatických dat, která jsou zpřesněna pomocí topografických modelů, jejichž využití umožňuje kromě výpočtu vlivu nadmořské výšky i zohlednění topografické situace na proudění vzduchu. V této práci jsem využil bioklimatické charakteristiky podchycující roční a sezónní variability klimatu v prostoru (bio01-bio19). @chelsa_bioclim_model Do analýz jsem navíc zahrnul i prediktor popisující počet dní v roce, kdy je na daném místě přítomna sněhová pokrývka (snow cover days, scd).

#import "typst/tables/pred_clim.typ": pred_clim
#pred_clim

Kromě charakterizace současného klimatu poskytuje dataset CHELSA-BIOCLIM pro tři časové řezy (2011–2040, 2041–2070 & 2071–2100) modely extrapolující klima do budoucnosti (tzv. earth system models:
GFDL-ESM4 @GFDL-ESM,
IPSL-CM6A-LR @IPSL-CM6A-LR,
MPI-ESM 1-2-HR @MPI-ESM1-2-HR,
MRI-ESM2-0 @MRI-ESM2-0,
&
UKESM1-0-LL @UKESM1-0-LL)
na základě různých emisních scénářů SSP (shared socioeconomic pathways: SSP1-2.6, SSP3-7.0 & SSP5-8.5 @oneil__cmip6_2016).

S ohledem na zachování metodické konzistence mezi jednotlivými časovými řezy jsem pro projekci modelů na historické klimatické podmínky použil dataset CHELSA-TraCE21k-bioclim @chelsa_trace_data @chelsa_trace_model, který poskytuje klimatické rekonstrukce od posledního glaciálního maxima po současnost v časových krocích 100 let a prostorovém rozlišení 30 úhlových sekund (cca 1 km#super([2])).

Klimatické prediktory jsem před vstupem do modelů prostorově sjednotil s ostatními rastrovými vrstvami. Rastrové vrstvy jsem nejprve reprojektoval do souřadnicového systému ETRS89-extended / LAEA Europe (EPSG:3035) a zarovnal na referenční rastr odpovídající nejhrubšímu použitému prostorovému rozlišení 1000 m. K tomuto účelu jsem použil metodu nejbližšího souseda, aby nedocházelo k interpolaci. Takto připravené vrstvy jsem následně převedl do jemnějších modelovacích rozlišení tak, že každá jemnější dceřinná buňka dědila hodnotu příslušné mateřské buňky. Tento postup zachoval původní informační obsah klimatických dat a zároveň umožnil jejich kombinaci s prediktory dostupnými v jemnějších prostorových rozlišeních.

==== Topografické prediktory

#v(7pt)

Pro analýzu topografie jsem v této práci použil globální elevační dataset _Copernicus DEM 30_ s prostorovým rozlišením 30 m. @copernicus_DEM Tento model je odvozen z dat mise dálkového průzkumu Země TanDEM-X a poskytuje tak nejpřesnější prostorové i absolutní zaměření poměrů na daných lokalitách mezi prediktory využitými v této práci. Data jsem získal prostřednictvím prostorového požadavku ve službě Copernicus Data Space Ecosystem @CDSE zprostředkovaného _openEO_ klientem v prostředí R. @openeo_R Stažené rastrové dlaždice jsem následně sloučil do mozaiky, reprojektoval do souřadnicového systému ETRS89-extended / LAEA Europe (EPSG: 3035) a maskoval polygonem zájmového území.

Topografické prediktory využité v této práci lze rozdělit do dvou skupin podle toho, jak popisují prostorové fenomény. První skupina charakterizuje vztah cílové buňky k jejímu okolí pomocí pohyblivého okna 3×3 buňky, tedy lokální topografický kontext. Druhá skupina popisuje vnitřní elevační variabilitu dané buňky při převodu z jemnějšího na hrubší prostorové měřítko. Přehled topografických prediktorů viz @tab:pred_dem.

Pro první skupinu jsem nejprve vytvořil DEM odpovídajícícho měřítka pomocí agregace původních dat _Copernicus DEM 30_. Hodnoty jsem agregoval podle mediánu. Z takto vzniklého modelu jsem pomocí _terra::terrain_ @terra vypočítal prediktorové vrstvy _slope_, _aspect_, _TPI_, _TRI_, _TRIriley_, _TRIrmsd_, _roughness_ a _flowdir_. _TPI_ (topographic position index) vyjadřuje rozdíl mezi výškou středové buňky a průměrem okolních buněk @TPI_weiss2001. Kladné hodnoty indexu značí lokálně vyvýšené pozice, například hřbety, a záporné hodnoty lokální sníženiny. Hodnoty okolo nuly představují plochý terén. _TRI_ (terrain ruggedness index) představuje průměr absolutních výškových rozdílů mezi středovou buňkou a okolím a _roughness_ rozdíl mezi maximální a minimální hodnotou v rámci pohyblivého okna. Prediktory _TRI_riley_ & _TRI_rmsd_ jsou deriváty jednoduššího _TRI_ snažící se lépe zachytit elevační variabilitu v geomorfologicky členitých oblastech. Jde o odmocninu součtu čtvercových rozdílů (_TRI_riley_, @TRI) a o odmocninu průměru čtvercových rozdílů (_TRI_rmsd_, @wilson_2007_GDAL). Tuto skupinu topografických prediktorů jsem rozšířil o prediktory _eastness_ a _northness_ odvozené z orientace svahu (_aspect_) jako sinus, respektive kosinus orientace svahu převedené na radiány. Tyto proměnné vyjadřují východo-západní a severo-jižní složky orientace svahu. V navazujících modelech jsem je použil jako zástupné prediktory za _aspect_ samotný, jelikož tento prediktor vykazuje kruhový charakter (360° = 0°) a není vhodný pro běžné algoritmy @wilson_2007_GDAL. Dalším rozšířením této skupiny je _HLI_ (heat load index, @HLI), který jsem vypočítal funkcí _spatialEco::hli_ @spatialEco. Tato metrika vyjadřuje potenciální teplotní zatížení svahu a kombinuje informaci o sklonu (_slope_) a aspektu (_aspect_), přičemž hodnoty se pohybují od chladnějších po teplejší loaklity. @HLI Posledním prediktorem, který jsem vypočítal pomocí pohyblivého okna je _TWI_ (topographic wetness index, @TWI). Vypočítal jsem ho z proměnných směr odtoku (_flowdir_), akumulovaná přispívající plocha (lokální "povodí") a sklon svahu (_slope_) v radiánech jako logaritmus poměru specifické přispívající plochy a tangens sklonu.

Druhá skupina zahrnuje prediktory, které jsem vytvořil během agregace jemných základních dat _Copernicus DEM 30_ do hrubšího prostorového měřítka. Z originálních dat jsem ‒ kromě _dem_median_, který sloužil jako podklad prediktorů první skupiny ‒ během agregace vypočítal proměnné _dem_sd_ (směrodatná odchylka nadmořských výšek), _dem_min_ (minimální nadmořská výška), _dem_max_ (maximální nadmořská výška) & _dem_range_ (rozdíl mezi maximální a minimální nadmořskou výškou).
Tyto prediktory tak nezachycují topografický kontext lokality, ale heterogenitu reliéfu uvnitř jedné modelovací buňky.

#pagebreak()
#set page(flipped: true)

#[
  #show figure.where(kind: table): set block(breakable: true)
  #import "typst/tables/pred_dem.typ": pred_dem
  #pred_dem
]

#pagebreak()
#set page(flipped: false)

==== Horninový substrát

#v(7pt)

Geologické podloží je v této práci reprezentováno vrstvou GLiM (Global Lithological Map, @GLIM). Tento projekt poskytuje globální vektorovou mapu pevninských geologických jednotek.
Pro spolehlivější pokrytí jednotlivých skupin hornin výskytovými daty jsem vrstva nejprve reklasifikoval do 3 tříd: _karbonátové_, _silikátové_ a _smíšené_ podloží (viz @tab:pred_geo). Metodiku reklasifikace jsem převzal z práce #cite(<chauvier_2021>, form: "prose"). Názvy kategorií byly zachovány podle převzaté metodiky, ačkoli nejsou z geologického hlediska zcela přesné, například kategorie karbonátového podloží zahrnuje také bazické magmatické horniny.
V druhém kroku jsem reklasifikovanou vrstvu rasterizoval podle centroidu do všech využitých rozlišení buněk s využitím souřadnicového systému ETRS89-extended / LAEA Europe (EPSG: 3035).

#import "typst/tables/pred_geo.typ": pred_geo
#pred_geo

==== Půdní prediktory

#v(7pt)

Pro doplnění prediktorové sady o informaci o půdních poměrech jsem použil tři vrstvy z databáze _SoilGrids250m_ @soilgrids_250m.
Konkrétně jde o absolutní hloubku k podloží (_absolute depth to bedrock_), udávanou v milimetrech, dostupnou vodní kapacitu do bodu vadnutí (_derived available soil water capacity until wilting point_), vyjádřenou jako objemový podíl, a půdní reakci měřenou ve vodě (_soil pH in H#sub("2")O_), zapsanou jako pH*10. Originální rastrová data jsem prostorově sjednotil s referenčními rastry a převedl do souřadnicového systému ETRS89-extended / LAEA Europe (EPSG: 3035). Protože byla zdrojová data poskytována v hrubším prostorovém rozlišení, než jaké jsem použil v nejjemnějších variantách modelů, hodnoty pro rozlišení 100 a 200 m jsem odvodil pomocí bilineární interpolace. Při převodu do rozlišení 500 a 1000 m jsem naopak vypočítal průměr hodnot původních buněk. Vzhledem k tomu, že se půdní charakteristiky mohou v čase měnit, využil jsem tyto prediktory pouze při trénování modelů zaměřených na co nejvěrnější charakterizaci současného rozšíření vhodných stanovišť.

==== Krajinný pokryv

#v(7pt)

Krajinný pokryv je v této práci reprezentován datasetem ESA WorldCover 2021. Tato data představují globální klasifikaci zemského povrchu v prostorovém rozlišení 10 m založenou na snímcích družic Sentinel-1 a Sentinel-2 @landcover_data. Dataset jsem v této práci použil jako kategorický prediktor zachycující současný biotopový stav lokalit (viz @tab:lc). Podklady jsem stáhl na základě prostorového dotazu z oficiálních #link("https://esa-worldcover.org/en")[stránek projektu]. Připravené dlaždice jsem nejprve sloučil do jedné mozaiky, oříznul a maskoval polygonem studovaného území a následně reprojektoval do souřadnicového systému ETRS89-extended / LAEA Europe (EPSG: 3035). Základní vrstvu jsem dále informovaně agregoval do rozlišení 100, 200, 500 a 1000 m podle modální hodnoty, přičemž jsem zvýhodňoval kategorii _bare/sparse vegetation_: v případě, že v buňce cílového rozlišení činil podíl této kategorie alespoň 5 %, celou buňku jsem klasifikoval jako _bare/sparse vegetation_. Tento postup měl omezit ztrátu prostorově málo rozsáhlých, avšak pro horské druhy potenciálně významných otevřených stanovišť při převodu do hrubšího rozlišení.

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    align: (center, left, left),
    stroke: none,
    inset: 5pt,

    table.header(
      [*Kód LC*],
      [*Původní název kategorie*],
      [*Český ekvivalent*],
    ),
    table.hline(),

    [10],  [Tree cover], [Stromový porost],
    [20],  [Shrubland], [Křoviny],
    [30],  [Grassland], [Travinná vegetace],
    [40],  [Cropland], [Zemědělsky obdělávaná půda],
    [50],  [Built-up], [Zastavěné plochy],
    [60],  [Bare / sparse vegetation], [Holý povrch / řídká vegetace],
    [70],  [Snow and ice], [Sníh a led],
    [80],  [Permanent water bodies], [Trvalé vodní plochy],
    [90],  [Herbaceous wetland], [Mokřady s bylinnou vegetací],
    [95],  [Mangroves], [Mangrovy],
    [100], [Moss and lichen], [Mechová a lišejníková vegetace],

    table.hline(),
  ),
  caption: [
    Přehled kategorií krajinného pokryvu
    datasetu ESA WorldCover 2021 @landcover_data.
  ],
) <tab:lc>

Podobně jako DEM je i vrstva kategorizovaného krajinného pokryvu založená na datech dálkového průzkumu Země a jde tudíž o prostorově velmi přesný produkt s poměrně vysokou rozlišovací přesností. Určitou nevýhodou pro využití v SDM je nepřenositelnost v čase. Z tohoto důvodu jsem krajinný pokryv _apriori_ vyloučil z modelů určených pro temporální extrapolaci.

== Příprava dat
=== Datové sady pro modelování, kolinearita prediktorů

#v(7pt)

Z individuálně připravených vrstev jsem následně vytvořil výchozí rastrové soubory (stacks) obsahující všechny kandidátní environmentální prediktory dostupné pro dané prostorové rozlišení. Pro účely temporálních projekcí jsem navíc připravil užší varianta prediktorových souborů, ze které jsem vyloučil prediktory reprezentující v čase proměnlivé fenomény a tudíž nevhodné pro extrapolaci mimo současnost (viz @tab:pred_sets).

V dalším kroku jsem na připravených souborech posuzoval kolinearitu mezi jednotlivými prediktory. Hodnoty prediktorů jsem pro tuto analýzu extrahoval dvojím způsobem: (i) z buněk pozorování jednotlivých druhů a (ii) v náhodně vybraném vzorku 50 tisíců buněk studovaného území. Dichotomie tohoto vzorkování měla v prvním případě předejít kolinearitě v datech, která přímo vstupují do modelu a ve druhém případě obecné kolinearitě, kterou by kvůli specifickým podmínkám vzorkovaných lokalit neodhalil přístup první.

Pro každý druh a každé prostorové rozlišení jsem na extrahovaných vzorcích provedl poloautomatizovaný výběr proměnných s využitím balíčku _collinear_ @collinear. V rámci procesu jsem kolinearitu posuzoval pomocí párové Pearsonovy korelace a podle faktoru inflace variance (VIF, variance inflation factor). Prahovou hodnotu maximální povolené korelace jsem stanovil na |R| = 0,7 a maximální VIF = 7 @dormann2013collinearity. Automatizované rozhodování mezi kolineárními prediktory jsem doplnil předem stanoveným prioritním pořadím proměnných. Účelem tohoto pořadí bylo prioritizovat ekologicky relevantní prediktory a naopak upozadit prediktory s relativně komplikovanou interpretovatelností @soley_2024_TOPTENHAZARDS @dormann2013collinearity a evidentními artefakty (např. CHELSA-BIOCLIM: bio08, bio9 mají v oblasti Balkánského poloostrova velmi ostré prostorové přechody mezi hodnotami, které nemohou mít fyzikální opodstatnění). Výsledky výběru prediktorů jsem pro následnou kontrolu vizualizoval pomocí balíčku _corrplot_ @corrplot.

#figure(
  caption: [Tabulka představuje dvě základní varianty prediktorových souborů, z nichž jsem na základě kolinearity vybíral prediktorové sady určené pro samotné modelování. Pořadí názvů prediktorů určuje jejich prioritu při odstraňování ze základního souboru.],
  table(
  columns: (18%, 56%, 26%),
  inset: 4pt,
  align: left,
  [Varianta], [Preferenční pořadí prediktorů], [Vyloučené prediktory],

  [*Bez #linebreak() temporální extrapolace*],
  [
    #set par(justify: false)
    #emph[bio06], #emph[bio05], #emph[bio10], #emph[bio11], #emph[scd], #emph[landcover], #emph[northness], #emph[bio14], #emph[bio12], #emph[HLI], #emph[TWI], #emph[dem_range], #emph[dem_sd], #emph[slope], #emph[TPI], #emph[TRI], #emph[TRI_riley], #emph[TRI_rmsd], #emph[bio18], #emph[bio19], #emph[bio04], #emph[bio01], #emph[bedrock], #emph[eastness], #emph[dem_median], #emph[aspect], #emph[depth_to_bedrock], #emph[pH_in_H2O], #emph[soil_water_cap], #emph[bio02], #emph[bio03], #emph[bio15]
  ],
  [
    #set par(justify: false)
    #emph[bio08], #emph[bio09], #emph[flowdir]
  ],

  [*Temporální extrapolace*],
  [
    #set par(justify: false)
    #emph[bio10], #emph[bio11], #emph[northness], #emph[scd], #emph[bio06], #emph[bio05], #emph[dem_sd], #emph[dem_range], #emph[TPI], #emph[TRI], #emph[TRI_riley], #emph[TRI_rmsd], #emph[bio18], #emph[bio19], #emph[bio04], #emph[bio01], #emph[slope], #emph[eastness], #emph[bedrock], #emph[dem_median], #emph[aspect], #emph[bio02], #emph[bio03], #emph[bio15]
  ],
  [
    #set par(justify: false)
    #emph[bio08], #emph[bio09], #emph[landcover], #emph[pH_in_H2O], #emph[HLI], #emph[soil_water_cap], #emph[depth_to_bedrock], #emph[TWI], #emph[flowdir]
  ],
)
) <tab:pred_sets>

Výsledkem filtrace jsem pro každý druh získal dvě sady prediktorů. První zahrnovala všechny prediktory vybrané na základě analýzy kolinearity, přičemž jsem zohlednil kolineární strukturu samostatně pro každou kombinaci druhu a prostorového rozlišení. Druhou sadu jsem omezil pouze na prediktory, které byly pro daný druh vybrány konzistentně ve všech prostorových rozlišeních. Tato společná sada mi umožnila porovnávat modely vytvořené při různých velikostech buněk, avšak na základě stejného souboru prediktorů. Obě takto vytvořené sady jsem následně použil jako vstupní data pro modelování rozšíření vhodných stanovišť.

== Modelování vhodnosti stanoviště

#v(7pt)

Modely druhového rozšíření jsem vytvářel metodou ensemble of small models (_ESM_) podle metodiky #cite(<breiner_2015>, form: "prose"). Tento přístup jsem zvolil kvůli relativně malému počtu pozorování modelovaných druhů a současně potřebě pracovat s větším množstvím environmentálních prediktorů. Vytvoření jednoho komplexního modelu obsahujícího všechny prediktory současně by v takové situaci mohlo vést k overfittingu. Metodou ESM jsem tomuto riziku předcházel tak, že jsem namísto jednoho komplexního modelu vytvářel všechny možné kombinace jednoduchých bivariátních modelů, které jsem testoval samostatně @lomba_2010 @breiner_2015.

Modelování jsem prováděl samostatně pro jednotlivé druhy a jednotlivá prostorová rozlišení prediktorů. Nejprve jsem k bodovým výskytovým datům přiřadil hodnoty všech prediktorů z příslušného souboru prediktorů. Každý záznam tak obsahoval informaci o presenci nebo absenci druhu, koordináty, váhu observace a hodnoty environmentálních prediktorů. Záznamy, pro které nebyla dostupná hodnota některého z použitých prediktorů, jsem vyloučil. Kategorické prediktory jsem pro účely modelování převedl na faktory. Samotný modelovací proces jsem zahájil vytvořením všech dostupných bivariátních kombinací pro každý použitý algoritmus:

$
  N_"modelů" = N_"biv. kombinací prediktorů" times N_"algoritmů"
$

Pro všechny rostlinné druhy a pro všechna rozlišení prediktorů jsem použil těchto 6 algoritmů: zobecněné lineární modely (_GLM_, #cite(<R>, form: "prose")), boosted regression trees (_GBM_, #cite(<gbm>, form: "prose")), zobecněné aditivní modely (_GAM_, #cite(<mgcv>, form: "prose")), klasifikační stromy (_CTA_, #cite(<rpart>, form: "prose")), multivariate adaptive regression splines (_MARS_, #cite(<earth>, form: "prose")) a random forest (_RF_, #cite(<ranger>, form: "prose")).

Jednotlivé bivariátní modely jsem trénoval na předem připravených prostorových cross-validačních foldech (viz @chap:CV a @fig:ESM) observačních dat, kdy jsem část dat použil k fitování modelu a část k jeho testování. Výsledky této cross-validace jsem pro každý jeden fold kvantifikoval pomocí Somersova D (dále také jako _S-D_, #cite(<somersD>, form: "prose") #cite(<Hmisc>, form: "prose")).

$ "Somersovo D" = 2 times ("AUC" - 0,5) $

Tato metrika vychází z běžně používaného AUC (_area under the receiver operating characteristic curve_), nabývá hodnot od _-1_ do _1_ a vyjadřuje diskriminační schopnost modelu, kde kladné hodnoty značí lepší než náhodné rozlišení presencí a absencí, zatímco nulové nebo záporné hodnoty ukazují na model s horší rozlišovací schopností než model náhodný.

V dalším kroku jsem hodnoty Somersova D pro daný bivariátní model zprůměroval a porovnal s hraniční hodnotou 0. Bivariátní modely s průměrným S-D $<=$ 0 jsem z dalších analýz vyloučil. Z modelů, které prošly sítem, jsem sestavil algoritmický soubor predikcí (_algo-ESM_, viz @fig:ESM), přičemž jsem příspěvek jednotlivých bivariátních modelů vážil jejich průměrným výkonem. Modely s vyšší hodnotou S-D tak měly v algo-ESM větší vliv než modely s nižší, avšak stále kladnou úspěšností. Soubor predikcí jsem sestavil pro každý algoritmus samostatně. Predikci takto sestavených algo-ESM jsem následně znovu vyhodnotil podle testovacích částí předpřipravených CV foldů a analogicky jako v kroku výše jsem vypočítal průměrné Somersovo D pro daný algo-ESM a porovnal jej s hraniční hodnotou, přičemž algo-ESM s průměrným S-D $<=$ 0 jsem z dalších analýz opět vyloučil. Pokud v tomto kroku nastala situace, že S-D#sub("algo-ESM") $<=$ 0, vyloučil jsem v daném běhu celou větev algoritmu z modelovacího procesu.

Po dokončení validačního procesu jsem nadále postupoval dle metodiky #cite(<breiner_2015>, form: "prose") a ponechané bivariátní modely znovu natrénoval na celém dostupném datasetu. Tento krok zajistil, že finální ESM model využíval pro odhad vztahu mezi výskytem druhu a prostředím všechna cenná dostupná data. Relativní příspěvky jednotlivých bivariátních modelů natrénovaných na celém datasetu jsem vážil pomocí vah získaných v prvním kroku sestavování algo-ESM a zároveň pomocí váhy algoritmu jako celku. Efektivní příspěvek bivariátního modelu je možné vyjádřit jako:

$
  w_"efektivní" = w_"bivariátní model" times w_"mateřský algo-ESM"
$

kde $w_"efektivní"$ vyjadřuje intenzitu příspěvku bivariátního modelu do celkového ESM, $w_"bivariátní model"$ vyjadřuje váhu daného bivariátního modelu mezi všemi ostatními bivariátními modely stejného algoritmu a $w_"mateřský algo-ESM"$ vyjadřuje váhu celého algoritmu.

Finální predikční výkonnost celého ensemble modelu jsem vyjádřil pomocí jediné hodnoty Somersova D. Tuto souhrnnou hodnotu jsem vypočítal během jednotlivých cross-validačních kroků z (i) projekce vážených predikcí bivariátních modelů na testovací část datového souboru v rámci jednoho algoritmu a (ii) projekce vážených predikcí jednotlivých algoritmických ESM na testovací část datového souboru. Tím jsem získal dvojitě váženou predikci pro každý jeden testovací bod a po proběhnutí procesu na všech CV foldech jsem tyto predikce spojil do jednoho vektoru, na němž jsem spočítal finální Somersovo D pro celý model @breiner_2015.

#figure(
  image("obj/pic/ESM_schema.png", height: 90%),
  caption: [
    Schématické znázornění modelovacího procesu ESM.
  ],
) <fig:ESM>

== Projekce

#v(7pt)

Vypočítané modely jsem promítl do dvou historických a dvou budoucích časových řezů. Jako reprezentativní body v minulosti jsem vybral dva časové řezy: poslední glaciální maximum (LGM, 21k BP) a holocénní klimatické optimum (HCO, 8k BP). Jelikož se v obou případech jedná o sporné vymezení konkrétních událostí (např. #cite(<davis2003>, form: "prose") ukazují, že HCO se v jižní Evropě neprojevovalo tak silně jako v Evropě severní), je nutné vnímat zvolené časové řezy jako částečně arbitrární rozhodnutí.

Pro vyjádření budoucí potenciální vhodnosti stanovišť jsem jednotlivé projekce agregoval napříč použitými klimatickými projekčními modely (earth system models, viz výše), přičemž jsem časové řezy a scénáře SSP ponechal odděleně. Z možných časových řezů připravených v rámci projektu CHELSA-BIOCLIM jsem ponechal pouze projekce do období 2041–2070 a 2071–2100. Agregaci jsem prováděl samostatně pro každou kombinaci druhu, prostorového rozlišení, časového řezu a scénáře SSP. Výslednou konsenzuální projekci jsem vypočítal jako průměr predikované vhodnosti stanoviště z jednotlivých projekcí založených na různých earth system models. Současně jsem pro stejnou sadu projekcí vypočítal směrodatnou odchylku jako vyjádření mezimodelové variability. Směrodatná odchylka zde tedy nepředstavuje variabilitu v modelech samotných, ale pouze prostorové vyjádření rozdílů mezi projekcemi založenými na různých klimatických modelech v rámci stejného scénáře SSP. Tento postup jsem zvolil, jelikož projekce rozšíření vhodných stanovišť do budoucích klimatických podmínek jsou zatíženy nejen nejistotou spojenou se samotným modelem rozšíření, ale také s volbou klimatického modelu a emisního scénáře. Ačkoli se v literatuře obvykle přistupuje k sofistikovanějším metodám spojování predikcí, i jednoduchá agregace může omezit závislost interpretace na jednom konkrétním klimatickém modelu @araujo_2007 @araujo_2005.

== Metoda Shape jako odhad projekční extrapolace v prostoru

#v(7pt)

Metoda Shape @shape_2023 představuje nástroj určený k posouzení míry extrapolace při prostorové či časové projekci modelů vhodnosti stanoviště.
Jejím principem je porovnání podmínek prostředí v projekční oblasti s podmínkami, na jejichž základě byl model kalibrován.

Pro každou rastrovou buňku jsem v mnohorozměrném environmentálním prostoru vypočítal Mahalanobisovu vzdálenost ke každému bodu z trénovací sady a z této množiny jsem pro danou buňku vybral nejnižší hodnotu (@fig:shape *(a)*).
Takto vypočtenou vzdálenost jsem následně škáloval disperzním faktorem trénovacích dat, čímž jsem získal bezrozměrnou metriku vyjadřující míru environmentální novosti dané lokality (@fig:shape *(b)*).
Nízké hodnoty metriky Shape odpovídají podmínkám blízkým trénovacím datům, a tedy lokalitám, kde model interpoluje v rámci známého environmentálního prostoru.
Oproti tomu vysoké hodnoty ukazují, že projekce je prováděna do podmínek, které nejsou v trénovacích datech výrazněji zastoupeny, a predikce v daných lokalitách je proto zatížena vyšší nejistotou.
//Výhodou této metody je skutečnost, že při výpočtu nevychází pouze z centroidu trénovacích dat, ale zohledňuje jejich skutečné rozložení v environmentálním prostoru.
//Díky tomu lépe vystihuje celkový rozsah trénovacích podmínek a umožňuje rozlišit oblasti, kde model v prostoru interpoluje a kde už dochází k extrapolaci.

#figure(
  image("obj/pic/shape.jpg"),
  caption: [Grafické znázornění metody Shape v zjednodušeném dvourozměrném prostoru. *(a)* Reprezentuje výpočet Mahalanobisových vzdáleností mezi projekčním bodem a všemi trénovacími body. Nejnižší vzdálenost vyznačena oranžově. *(b)* Vyjádření metriky Shape _S#sub[pi]_ pro projekční body. _A_ značí disperzní faktor trénovacích dat. Vyšší hodnota _S#sub[pi]_ značí vyšší míru environmentální novosti a tudíž vyšší míru extrapolace modelu. Převzato z #cite(<shape_2023>, form: "prose")],
) <fig:shape>

V rámci této práce jsem metriku Shape použil jako hlavní nástroj k posuzování míry extrapolace. Za tímto účelem jsem její hodnoty pro každý model a každou projekci zobrazil prostorově, což mi umožnilo hodnotit věrohodnost predikcí v jednotlivých lokalitách, a zároveň v bivariátních grafech. Ty znázorňovaly rozložení kombinací hodnot prediktorů ve dvourozměrném environmentálním prostoru a usnadňovaly posouzení, zda byly jednotlivé gradienty v trénovacích datech dostatečně provzorkovány.

== Prohlášení k metodám

#v(7pt)

Veškeré analýzy byly provedeny v prostředí R, verze 4.2.2 ‒ Innocent and Trusting @R, klíčové balíčky jsou citovány v rámci textu metodiky. Vizualizace a kontrola výstupních rastrů probíhala v programu QGIS, verze 3.28.9 ‒ Firenze @QGIS_software.

#line(length: 100%)

Část výpočtů byla provedena s využitím výpočetních zdrojů MetaCentra:

#align(
  left,
)[
  #block(
    width: 90%,
  )[
    Tato práce byla podpořena Ministerstvem školství, mládeže a tělovýchovy České republiky prostřednictvím e-INFRA CZ (ID:90254).
  ]
]

#line(length: 100%)

Prohlašuji, že při přípravě předložené práce byly použity následující nástroje AI uvedenými způsoby:

#align(
  left,
)[
  #block(
    width: 80%,
  )[
    *ChatGPT* v období *1. 11. 2025 – #datum*, popis použití: Kód využitý ke zpracování dat a jejich analýze jsem částečně vytvářel s pomocí velkého jazykového modelu ChatGPT. Tento model jsem dále částečně používal k vyhledávání odborných publikací, návrhům textů této práce a jazykovým korekturám.
  ]
]
Po použití uvedených nástrojů umělé inteligence jsem důkladně revidoval a upravil obsah podle potřeby a plně přejímám odpovědnost za výslednou podobu práce.

#line(length: 100%)

Skripty a observační data využitá v rámci této diplomové práce jsou dohledatelná ve veřejném repozitáři na GitHub na adrese #link("https://github.com/zbubster/Western-Balkans-SDM-thesis")[https://github.com/zbubster/Western-Balkans-SDM-thesis].

== Modelové větve

#v(7pt)

Pro každý ze šesti studovaných druhů a každé ze čtyř prostorových rozlišení (1000 m, 500 m, 200 m a 100 m) jsem vytvořil tři samostatné varianty ensemble of small models (ESM), které se lišily sadou vstupních prediktorů.

+ První varianta zahrnovala pouze prediktory extrapolovatelné v čase. Modely natrénované na současných environmentálních podmínkách jsem kromě současnosti projektoval také do dvou období minulosti (21k BP, LGM a 8k BP, HCO) a dvou období budoucnosti (2041–2070 a 2071–2100). Pro každý budoucí časový řez jsem samostatně zpracoval tři scénáře sdílených socioekonomických trajektorií (SSP1-2.6, SSP3-7.0 a SSP5-8.5). Ačkoli jsem modely této sady natrénoval ve všech čtyřech prostorových rozlišeních, projekce do historických a budoucích environmentálních podmínek jsem vytvořil pouze v rozlišeních 1000, 500 a 200 m. Dále _Modely na extrapolovatelných prediktorech_.

+ Druhá varianta vycházela ze všech vybraných prediktorů, včetně proměnných, které nebylo možné smysluplně přenášet v čase, například krajinného pokryvu a půdních prediktorů. Tyto modely jsem použil především k co nejúplnějšímu popisu současného rozšíření vhodných stanovišť. Dále _Modely na všech prediktorech_.

+ Třetí varianta byla založena na sadě prediktorů společné všem prostorovým rozlišením daného druhu, tedy prediktorů splňujících podmínky kolinearity ve všech rozlišeních. Tato varianta mi umožnila porovnat vliv prostorového rozlišení na výsledky modelování. Dále _Modely na společných prediktorech_.

Napříč všemi druhy a rozlišeními jsem tedy celkem vytvořil 72 finálních ESM, ze kterých vzniklo 72 projekcí současné vhodnosti stanovišť, 36 historických projekcí a 540 budoucích projekcí (tyto jsem však zprůměroval přes klimatické modely do 108 projekcí budoucích environmentálních podmínek). Celkem tedy v rámci této práce prezentuji 216 projekcí.

// # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - #

// výsledky a diskuse
#pagebreak()

= Výsledky a diskuse
== Souhrnný přehled modelů

#v(7pt)

V úvodní části této kapitoly jsou prezentovány souhrnné výsledky všech tří modelovacích větví napříč studovanými druhy a prostorovými rozlišeními. Následují druhově specifické podkapitoly, v nichž jsou společně prezentovány a diskutovány výstupy jednotlivých modelovacích větví. V případě modelů na extrapolovatelných a na všech dostupných prediktorech jsou prezentovány výstupy ESM v rozlišení, které v rámci příslušné modelovací větve dosáhlo nejvyšší hodnoty Somersova D, zatímco u modelů na společných prediktorech jsou výsledky prezentovány napříč všemi rozlišeními. Na druhově specifické podkapitoly navazuje souhrnná diskuse.

Všechny modelové sady byly trénovány na stejném základním souboru pozorování výskytu studovaných druhů, jehož velikost se však mezi prostorovými rozlišeními měnila v důsledku prostorové agregace a odstraňování duplicit. Počty presenčních a absenčních pozorování použitých při trénování modelů a jim přiřazené váhy jsou shrnuty v @tab:observ. U druhů _Gentiana tergestina_ a _Primula kitaibeliana_ se způsob vážení presencí lišil v důsledku zahrnutí nálezových záznamů z databáze Flora Croatica @flora_croatica_database.

#v(-5pt)
#line(length: 100%)
#v(-10pt)

#import "typst/tables/res_observ.typ": observ_table
#observ_table

V navazujících třech souhrnných tabulkách uvádím kompletní výsledky pro jednotlivé druhy v rámci všech tří modelovacích větvích. Každá tabulka představuje pro danou modelovací větev napříč druhy a prostorovými rozlišeními (i) prediktory, na nichž byl daný model trénován, (ii) počty fitovaných a (iii) ponechaných bivariátních modelů a (iv) výsledné Somersovo D. V rámci navazujících druhově specifických výsledků prezentuji výsledky pro jednotlivé modely v rozlišení s nejvyšším výsledným Somersovým D. Všechny ostatní výsledky jednotlivých modelovacích větví, včetně modelů s nižším než nejvyšším Somersovým D a podrobnými výstupy metriky Shape, jsou uvedeny v druhově specifických přílohách.

#heading(level: 3, outlined: false, numbering: none)[Modely na extrapolovatelných prediktorech]

Modely na časově extrapolovatelných prediktorech (@tab:extrapol_result_table) umožňují porovnat současnou vhodnost stanovišť s projekcemi pro poslední glaciální maximum, holocenní klimatické optimum a období 2041–2070 a 2071–2100 podle scénářů SSP1-2.6, SSP3-7.0 a SSP5-8.5. Pro jednotlivé druhy následně prezentuji model v rozlišení s nejvyšším Somersovým D, konkrétně projekci odvozených vztahů na současných podmínkách, projekci do LGM, projekci do HCO a dvě trojice projekcí do budoucnosti: pro dva časové řezy (2041–2070 a 2071–2100) projekce podle tří scénářů SSP, které vznikly průměrováním pěti projekcí založených na různých klimatických modelech (earth system models).

#heading(level: 3, outlined: false, numbering: none)[Modely na všech prediktorech]

V rámci této modelovací větve nedocházelo k časové projekci odvozených vztahů, což mi umožnilo využít i prediktory, jejichž přenos v čase je nemožný, nebo problematický. Do výběru prediktorů podle kolinearity tudíž vstupovaly v této větvi také půdní proměnné a krajinný pokryv (@tab:noextrapol_all_result_table). V rámci druhových podkapitol opět prezentuji model v rozlišení s nejvyšším Somersovým D. Projekci současné vhodnosti stanovišť doplňují křivky odpovědí druhu na gradient prediktoru a projekce metriky Shape, která vyjadřuje míru odlišnosti podmínek v oblasti projekce od podmínek zastoupených v trénovacích datech.

#heading(level: 3, outlined: false, numbering: none)[Modely na společných prediktorech]

V této modelovací větvi byla pro daný druh využita stejné sada prediktorů napříč všemi rozlišeními modelů (@tab:noextrapol_common_result_table). U jednoho druhu tedy dochází mezi modely ke změnám v počtu platných pozorování a částečně i ke změně informace doručené prediktory (platí u prediktorů s jemným rozlišením originálních dat). Vliv prostorového rozlišení lze proto porovnat na relativních příspěvcích prediktorů, výkonnosti modelů prezentované jako predikce pro skutečné presence a absence a na křivkách odpovědí.

#import "typst/tables/res_extrapol.typ": extrapol_result_table
#extrapol_result_table

#import "typst/tables/res_noextrapol_all.typ": noextrapol_all_result_table
#noextrapol_all_result_table

#import "typst/tables/res_noextrapol_common.typ": noextrapol_common_result_table
#noextrapol_common_result_table

#pagebreak(weak: true)
== _Gentiana dinarica_

#v(7pt)

Pro prezentaci výsledků modelování druhu _Gentiana dinarica_ jsem v rámci větve na všech prediktorech vybral ESM v prostorovém rozlišení 1000 m a v rámci větve na extrapolovatelných prediktorech ESM v rozlišení 500 m. Podrobné výstupy všech vytvořených modelů, včetně prostorových projekcí a bivariátních grafů metriky Shape, uvádím v druhové příloze (append_GD.pdf).

#heading(level: 3, outlined: false, numbering: none)[Všechny prediktory ‒ 1000 m]

#figure(
  esm_shape_noextrapol(
    "GD",
    1000,
    colin: "all_selected",
  ),
  caption: [Vlevo projekce nejúspěšnějšího ESM pro druh _Gentiana dinarica_ v rozlišení 1000 m (Somersovo D: 0,733). Vpravo prostorová ditribuce metriky Shape pro data, na která byl model projektován.],
)

#[
  #show figure.where(kind: image): set block(breakable: true)

  #figure(
    response-curves-grid(
      "GD",
      1000,
      "complex",
      colinearity: "all_selected",
      extrapolation: "noextrapol",
      columns: 5,
    ),
    caption: [Křivky odpovědí druhu _Gentiana dinarica_ v rozlišení 1000 m. Vyjadřují změnu průměrné pravděpodobnosti výskytu druhu na gradientu daného prediktoru (plná linka). Sestaveny byly z ponechaných bivariátních modelů (tenké linky) obsahujících příslušný prediktor, kdy jejich predikce byly nejprve váženě agregovány v rámci jednotlivých algoritmů a následně mezi algoritmy podle jejich vah v rámci finálního ESM.],
  )
]

#heading(level: 3, outlined: false, numbering: none)[Společné prediktory]

#figure(
  image(
    "outputs/summary/figures/predictor_contributions/recent_noextrapol_weights_common/GD/heatmap.png",
    height: 40%,
  ),
  caption: [Relativní příspěvek jednotlivých prediktorů do finálního ESM. Jednotlivé příspěvky byly odvozeny z efektivních vah ponechaných bivariátních modelů ve finálním ensemble, přičemž váha každého bivariátního modelu byla rovným dílem rozdělena mezi oba prediktory.],
)

#figure(
  image("outputs/ESM/recent_noextrapol_weights_common/GD/OOF_prediction_common_grains.png", height: 30%),
  caption: [Krabicové grafy představují rozložení predikovaných hodnot mezi jednotlivými úrovněmi prostorového rozlišení. Predikce pro absence a presence jsou zobrazeny odděleně, přičemž barva reprezentuje dané prostorové rozlišení.],
)

#figure(
  response-curves-common-grid(
    "GD",
    columns: 3,
  ),
  caption: [Křivky odpovědí druhu _Gentiana dinarica_ na měnící se podmínky prostředí napříč prostorovými rozlišeními. Tato jsou vyznačena barevně. Křivky vyjadřují změnu průměrné pravděpodobnosti výskytu druhu na gradientu daného prediktoru.],
)

#heading(level: 3, outlined: false, numbering: none)[Časově extrapolovatelné prediktory ‒ 500 m]

#extrapol_proj_grid(
  species: "GD",
  grain: 500,
  caption: [Projekce pro nejúspěšnější ESM druhu _Gentiana dinarica_ v rozlišení 500 m (Somersovo D: 0,721).],
)

#heading(level: 3, outlined: false, numbering: none)[Diskuse výsledků]

Pro modelování rozšíření _Gentiana dinarica_ bylo v závislosti na prostorovém rozlišení dostupných 32 až 49 presenčních a 240 až 552 absenčních pozorování, přičemž všechny presence pocházely z vlastního terénního průzkumu. V modelovací větvi trénované na společných prediktorech a na všech dostupných prediktorech patřily mezi nejvýznamnější prediktory především _minimální teplota nejchladnějšího měsíce_ (bio06), _roční úhrn srážek_ (bio12), _srážky nejsuššího měsíce_ (bio14) a dále _hloubka půdy_ a _krajinný pokryv_. Křivky odpovědí ukazují vyšší vhodnost stanovišť na lokalitách s nízkou minimální zimní teplotou a vyšším úhrnem srážek v průběhu roku i nejsuššího měsíce. Z půdních charakteristik byly jako vhodnější hodnoceny oblasti s mělčí půdou, avšak nikoli půdy s nejnižší schopností zadržovat vodu. Celkový příspěvek krajinného pokryvu stoupal se snižujícícm se rozlišením, přičemž nejvyšší predikovaná vhodnost spadala do kategorie 30 (_Grassland_). Při ananlýze modelů trénovaných na společných prediktorech vykazoval druh velmi podobné reakce na výše zmíněné prediktory. Zajímavý je nicméně nárůst predikované vhodnosti u kategorie 40 (_Cropland_) krajinného pokryvu, který je patrný při rozlišení 100 m. Tento vzestup je pravděpodobně zpsoben chybnou klasifikací některých buňěk krajinného pokryvu v disturbovaných částech travinných biotopů, což dokládá úplné vymizení této kategorie při agregaci do větších rozlišení. Ve větvi určené pro časové projekce byly výše zmíněné bioklimatické prediktory (bio06, bio12, bio14) nahrazeny _průměrnou teplotou během nejteplejšího čtvrtletí_ (bio10) a _srážkami nejteplejšího čtvrtletí_ (bio18). Tyto prediktory však naznačovaly analogický vztah, kdy vhodnost stanoviště vzrůstala se snižující se průměrnou teplotou a zvyšujícícmi se srážkami. Výsledné křivky odpovědi druhu je možné interpretovat jako vazbu na otevřená horská prostředí, vyznačující se nižšími teplotami a vyššími srážkami v průběhu celého roku. Zároveň vazba na lokality s mělkou půdou a současně vyhýbání se půdám s nejnižší vodní kapacitou může ukazovat na vazbu k místům, která omezují rozvoj zapojené vegetace, ale zároveň nevysychají natolik, aby znemožňovala dlouhodobé přežívání druhu. Tato představa je v souladu s popisem stanoviště v #cite(<josifovic_5>, form: "prose")

Zahrnutí půdních proměnných a krajinného pokryvu vedlo ve srovnání s časově extrapolovatelnou větví ke zvýšení diskriminační schopnosti ve třech ze čtyř prostorových rozlišení. Somersovo D se při 1000 m zvýšilo z 0,671 na 0,733, při 200 m z 0,453 na 0,597 a při 100 m z 0,616 na 0,702; pouze při 500 m zůstalo prakticky neměnné. Zlepšení bylo tedy nejvýraznější v rozlišení 200 m, zatímco u nejúspěšnějšího časově extrapolovatelného modelu (500 m) nepřinesly dodatečné proměnné téměř žádný přínos. Toto naznačuje, že půdní podmínky a krajinný pokryv mohou pomáhat rozlišit lokální vhodnost uvnitř klimaticky vhodných horských oblastí, avšak základní regionální rozmístění druhu je již poměrně dobře určeno klimatem, topografií a podložím. Zde je však nutné zdůraznit, že výsledek není vhodné interpretovat jako čistý vliv půdních a vegetačních prediktorů, jelikož mezi modelovacími větvemi a rozlišeními částečně měnilo i složení ostatních prediktorů.

Projekce na současné podmínky porstředí lokalizovaly nejvyšší vhodnost do izolovaných horských oblastí centrálních a jihovýchodních Dinarid, navazujících západobalkánských pohoří a středně vysokou vhodnost stanovišť predikovaly i v severozápadní části studované oblasti. Na druhou stranu nížiny a i vyšší polohy na jihovýchodě oblasti byly predikovány jako nevhodné. Tento základní prostorový vzorec byl stabilní napříč modelovacími větvemi i prostorovými rozlišeními a jemnější modely dále rozdělovaly vhodné horské celky do podrobnější mozaiky. Projekce se tak dobře shodují s dosavadní rámcovou znalostí západobalkánské části areálu @josifovic_5.

Pro časové projekce byl jako nejúspěšnější vybrán model v rozlišení 500 m se Somersovým D 0,721. Křivky odpovědí tohoto modelu spojovaly vhodnost především s chladnějšími letními podmínkami a vyššími srážkami během teplého a suchého období. Během posledního glaciálního maxima model předpovídal zeslabení vhodnosti stanovišť v současných centrech výskytu v centrálních Dinaridech a naopak zvýšení potenciální vhodnosti v severozápadní části studovaného území. Tento prostorový posun je zajímavý zejména v kontextu současného disjunktního rozšíření _Gentiana dinarica_ v Dinaridech a Apeninách a genetické příbuznosti tohoto druhu s východoalpskými populacemi _G. clusii_ @christe2014intraspecific. Nabízí se tak hypotéza, že severozápadní část studovaného území mohla během posledního glaciálu představovat významnou oblast přežívání druhu, odkud následně během postglaciálu docházelo k jeho šíření jak jihovýchodním směrem do Dinarid, tak západním směrem na Apeninský poloostrov. Ověření tohoto scénáře by však vyžadovalo rozšíření modelovaného území o Apeniny a jihovýchodní Alpy a propojení prostorových projekcí s genetickými daty. Projekce do LGM byla současně doprovázena relativně nízkými hodnotami Shape, což zvyšuje věrohodnost predikovaného geografického posunu vhodných stanovišť. Skutečné rozšíření vhodných stanovišť během glaciálu však vedle klimatu pravděpodobně ovlivňovalo velké množství dalších faktorů jako na příklad reakce jiných druhů společenstva a dostupnost vhodných mikroklimaticky ovlivněných stanovišť.
Projekce do holocenního klimatického optima ukazovala téměř úplné vymizení vhodných podmínek, současně však právě tato projekce vykazovala rozsáhlé oblasti vysokých hodnot Shape ‒ zvláště s přibývající kontinentalitou. Predikovaný úbytek vhodných stanovišť v důsledku holocenního oteplení je tak nutné interpretovat s větší rezervou než změny predikované pro období LGM. Pokud během HCO skutečně docházelo k výraznému omezení klimaticky vhodných stanovišť, mohl být jejich úbytek dále umocněn rozvojem zapojené vegetace i ve vyšších nadmořských výškách @birks2008alpines.

Budoucí projekce shodně naznačovaly postupné omezování a fragmentaci vhodných podmínek, přičemž rozdíly mezi emisními scénáři byly menší v období 2041–2070 než v období 2071–2100. Nejméně výrazný úbytek byl predikován ve scénáři SSP1-2.6, zatímco při SSP3-7.0 a zejména SSP5-8.5 zůstávaly na konci století pouze malé izolované oblasti vyšší vhodnosti v oblasti pohoří Prokletije. Směrodatná odchylka mezi projekcemi na základě jednotlivých _earth system models_ byla ve všech scénářích i časových řezech ve většině území relativně nízká (maximálně okolo 0,1), což ukazuje na obecnou shodu v predikované změně podmínek napříč modely. Z hlediska environmentální extrapolace vykazovaly jádrové oblasti současného rozšíření poměrně nízké hodnoty Shape, což podobně jako u projekce do LGM poukazuje na skutečnost, že změna v rozložení predikovaných vhodných stanovišť pravděpodobně není způsobena extrapolační chybou, nýbrž změnou podmínek reprezentovaných prediktory. Vysoké hodnoty této metriky jsou patrné pouze v nížinách, severovýchodní a jihovýchodní části studovaného území. Předpokládané budoucí zmenšování a fragmentace vhodných stanovišť mohou být závažné kvůli omezenému prostoru pro další elevační posun a rostoucí izolaci vrcholových populací. Je zároveň možné, že lokální mikrorefugia mohou ústup druhu částečně zpomalit a umožní populacím přežívat na izolovaných lokalitách i přes změny v okolním prostředí.

#pagebreak(weak: true)
== _Gentiana tergestina_

#v(7pt)

Pro prezentaci výsledků modelování druhu Gentiana tergestina jsem v rámci větve na všech prediktorech i větve na extrapolovatelných prediktorech vybral ESM v prostorovém rozlišení 200 m. Podrobné výstupy všech vytvořených modelů, včetně prostorových projekcí a bivariátních grafů metriky Shape, uvádím v druhové příloze (append_GT.pdf).

#heading(level: 3, outlined: false, numbering: none)[Všechny prediktory ‒ 200 m]

#figure(
  esm_shape_noextrapol(
    "GT",
    200,
    colin: "all_selected",
  ),
  caption: [Vlevo projekce nejúspěšnějšího ESM pro druh _Gentiana tergestina_ v rozlišení 200 m (Somersovo D: 0,519). Vpravo prostorová ditribuce metriky Shape pro data, na která byl model projektován.],
)

#[
  #show figure.where(kind: image): set block(breakable: true)

  #figure(
    response-curves-grid(
      "GT",
      200,
      "complex",
      colinearity: "all_selected",
      extrapolation: "noextrapol",
      columns: 5,
    ),
    caption: [Křivky odpovědí druhu _Gentiana tergestina_ v rozlišení 200 m. Vyjadřují změnu průměrné pravděpodobnosti výskytu druhu na gradientu daného prediktoru (plná linka). Sestaveny byly z ponechaných bivariátních modelů (tenké linky) obsahujících příslušný prediktor, kdy jejich predikce byly nejprve váženě agregovány v rámci jednotlivých algoritmů a následně mezi algoritmy podle jejich vah v rámci finálního ESM.],
  )
]

#heading(level: 3, outlined: false, numbering: none)[Společné prediktory]

#figure(
  image(
    "outputs/summary/figures/predictor_contributions/recent_noextrapol_weights_common/GT/heatmap.png",
    height: 40%,
  ),
  caption: [Relativní příspěvek jednotlivých prediktorů do finálního ESM. Jednotlivé příspěvky byly odvozeny z efektivních vah ponechaných bivariátních modelů ve finálním ensemble, přičemž váha každého bivariátního modelu byla rovným dílem rozdělena mezi oba prediktory.],
)

#figure(
  image("outputs/ESM/recent_noextrapol_weights_common/GT/OOF_prediction_common_grains.png", height: 30%),
  caption: [Krabicové grafy představují rozložení predikovaných hodnot mezi jednotlivými úrovněmi prostorového rozlišení. Predikce pro absence a presence jsou zobrazeny odděleně, přičemž barva reprezentuje dané prostorové rozlišení.],
)

#figure(
  response-curves-common-grid(
    "GT",
    columns: 3,
  ),
  caption: [Křivky odpovědí druhu _Gentiana tergestina_ na měnící se podmínky prostředí napříč prostorovými rozlišeními. Tato jsou vyznačena barevně. Křivky vyjadřují změnu průměrné pravděpodobnosti výskytu druhu na gradientu daného prediktoru.],
)

#heading(level: 3, outlined: false, numbering: none)[Časově extrapolovatelné prediktory ‒ 200 m]

#extrapol_proj_grid(
  species: "GT",
  grain: 200,
  caption: [Projekce pro nejúspěšnější ESM druhu _Gentiana tergestina_ v rozlišení 200 m (Somersovo D: 0,48).],
)

#heading(level: 3, outlined: false, numbering: none)[Diskuse výsledků]

Pro modelování rozšíření druhu _Gentiana tergestina_ bylo v závislosti na prostorovém rozlišení dostupných 136 až 242 presenčních a 179 až 418 absenčních pozorování, což představovalo nejpočetnější soubor presencí ze všech studovaných druhů. Přesto modely vykazovaly napříč všemi modelovacími větvemi pouze poměrně nízkou diskriminační schopnost. Somersovo D se u časově extrapolovatelných modelů pohybovalo mezi 0,390 a 0,480 a po zahrnutí všech dostupných prediktorů došlo jenom k malému posunu na hodnoty mezi 0,356 a 0,519. Nejvyšší hodnoty bylo konzistentně dosaženo při rozlišení 200 m, avšak ani zde nebylo rozdělení predikcí pro presence a absence zřetelně oddělené. Samotný vysoký počet výskytových záznamů tedy v tomto případě nevedl k přesnějšímu vymezení environmentálních podmínek asociovaných s výskytem druhu. To může souviset s jeho relativně širokou ekologickou amplitudou, ale také s tím, že presence a absence ve studované oblasti zaujímají značně podobný environmentální prostor. Zároveň byla část presenčních dat převzata z databáze Flora Croatica Database, zatímco absence pocházely pouze z vlastního terénního průzkumu. Tento fakt způsobil nerovnoměrné zastoupení presnecí a absencí v prostoru, kdy pro chorvatské lokality absence chyběly, což se pravděpodobně promítlo i do rozložení observačních hodnot v prostoru environmentálním.

Na rozdíl od _Gentiana dinarica_ neposkytovaly křivky odpovědí _Gentiana tergestina_ jednoznačný obraz klimatických nároků druhu. U téměř všech bioklimatických proměnných byly patrné nepravidelné průběhy s několika lokálními optimy vhodnosti oddělenými různě hlubokými propady. Takové průběhy mohou odrážet komplexnější ekologické vztahy, kdy je vhodnost stanoviště podmíněna specifickými kombinacemi klimatických proměnných, případně mohou souviset s ekologickou diferenciací populací v rámci areálu druhu. Vzhledem k relativně nízké diskriminační schopnosti modelů a nerovnoměrnému provzorkování environmentálního prostoru však nelze vyloučit, že výsledné tvary křivek odpovědí vznikají vlivem struktury vstupních dat. Situaci nezlepšovaly ani topografické proměnné, jelikož křivky odpovědí druhu na jejich gradienty vykazovaly téměř vždy plochý průběh, pouze občas s mírným náznakem změny vhodnosti (např. sklon u prediktoru TWI). Výraznější a ekologicky lépe interpretovatelné vztahy poskytoval krajinný pokryv, kde byly jako vhodnější hodnoceny především kategorie 30 (_Grassland_) a 60 (_Bare/Sparse vegetation_), a horninový substrát, u kterého modely zvýhodňovaly kategorii 1 zahrnující karbonátové a obecně bazické horniny. Takový výsledek odpovídá známému výskytu druhu na otevřených vápencových trávnících @josifovic_5. Zahrnutí půdních proměnných a krajinného pokryvu však nevedlo k systematickému zlepšení modelů. Ve srovnání s časově extrapolovatelnou větví vzrostlo Somersovo D při 200 m z 0,480 na 0,519 a při 100 m z 0,404 na 0,426, zatímco při 500 a 1000 m se diskriminační schopnost mírně snížila. Přidané proměnné tedy poskytly určitou informaci v jemnějších prostorových rozlišeních, ale nedokázaly odstranit základní překryv mezi environmentálními podmínkami presencí a absencí.

Jedním z možných důvodů slabé diskriminační schopnosti může být také vynechání relevantních bioklimatických prediktorů. U ostatních studovaných druhů patřily teplotní prediktory mezi hlavní proměnné oddělující vysokohorské lokality od níže položených oblastí. U druhu _Gentiana tergestina_ sice například _průměrná teplota nejteplejšího čtvrtletí_ (bio10) patřila mezi významnější proměnné časově extrapolovatelné větve a _minimální teplota nejchladnějšího měsíce_ (bio06) byla zahrnuta v dalších modelovacích větvích, reakce druhu však nebyly dostatečně silné a konzistentní, aby modely jednoznačně omezily na vyšší horské polohy. Je tedy možné, že výběr prediktorů na základě kolinearity a skutečná širší teplotní tolerance druhu vedla k tomu, že modelům chybí silný gradient, který by oddělil vhodné a nevhodné oblasti. To samo o sobě nemusí být ekologicky nereálné, jelikož dle literatury druh _Gentiana tergestina_ není striktně alpinským druhem a na Balkáně se vyskytuje i ve výrazně nižších polohách (např. slovinský Kras @gt_col).

Ačkoli je interpretovatelnost prostorových projekcí nejistá, vykazovaly podobný obecný trend jako u druhu _Gentiana dinarica_. Během posledního glaciálního maxima došlo podle modelu k poklesu vhodnosti v centrální části Dinarid a naopak ke zvýšení vhodnosti některých horských masivů na periferii studované oblasti a projekce do holocenního klimatického optima ukazovala výrazné omezení vhodných podmínek v centrální části studovaného území a jejich přetrvávání především na severozápadě. Vzhledem k současnému výskytu druhu i na otevřených travinných stanovištích v nižších nadmořských výškách se nabízí otázka, zda jeho rozšíření během glaciálu nebylo spíše spojeno s otevřenou vegetací na periferii horských masivů než se stanovišti odpovídajícími současnému alpinu. Následný úbytek vhodnosti predikovaný pro období HCO by v takovém případě mohl odpovídat vlivu postglaciální expanze lesní vegetace @birks2008alpines. Budoucí scénáře shodně ukazovaly postupný pokles vhodnosti, který se však projevoval spíše celkovým snížením predikovaných hodnot než významnější změnou jejich prostorového rozložení. Vzhledem k nízké diskriminační schopnosti výchozího modelu a nepravidelným křivkám odpovědí je však nutné k těmto výsledkům přistupovat s rezervou. Široké projekce modelu na všech dostupných prediktorech mohou zároveň souviset se strukturou výskytových dat a vysokým významem krajinného pokryvu, jelikož kategorie 30 (_Grassland_) nerozlišuje ekologicky odlišná travinná společenstva. Zaměření terénního sběru bylo výhradně na horské lokality, kde byla předpokládána přítomnost zájmových druhů, což mohlo způsobit, že model neměl možnost rozlišit horská travinná stanoviště s výskytem druhu od nížinných travinných biotopů. Doplnění výskytových dat z těchto stanovišť by proto mohlo pomoci objasnit, zda rozsáhlá predikovaná vhodnost a multimodální průběhy křivek odpovědí odrážejí skutečně širokou ekologickou valenci druhu _Gentiana tergestina_, ekologickou diferenciaci jeho populací podél výškového gradientu, či jsou do značné míry artefaktem modelování způsobeným nedostatečným pokrytím environmentálního prostoru výskytovými daty. V případě zjištění rozdílných ekologických nároků horských a nížinných populací by bylo zajímavé posoudit, zda je tato ekologická diferenciace doprovázena také diferenciací genetickou.

#pagebreak(weak: true)
== _Primula kitaibeliana_

#v(7pt)

Pro prezentaci výsledků modelování druhu Primula kitaibeliana jsem v rámci větve na všech prediktorech i větve na extrapolovatelných prediktorech vybral ESM v prostorovém rozlišení 200 m. Podrobné výstupy všech vytvořených modelů, včetně prostorových projekcí a bivariátních grafů metriky Shape, uvádím v druhové příloze (append_PK.pdf).

#heading(level: 3, outlined: false, numbering: none)[Všechny prediktory ‒ 200 m]

#figure(
  esm_shape_noextrapol(
    "PK",
    200,
    colin: "all_selected",
  ),
  caption: [Vlevo projekce nejúspěšnějšího ESM pro druh _Primula kitaibeliana_ v rozlišení 200 m (Somersovo D: 0,904). Vpravo prostorová ditribuce metriky Shape pro data, na která byl model projektován.],
)

#[
  #show figure.where(kind: image): set block(breakable: true)

  #figure(
    response-curves-grid(
      "PK",
      200,
      "complex",
      colinearity: "all_selected",
      extrapolation: "noextrapol",
      columns: 5,
    ),
    caption: [Křivky odpovědí druhu _Primul kitaibeliana_ v rozlišení 200 m. Vyjadřují změnu průměrné pravděpodobnosti výskytu druhu na gradientu daného prediktoru (plná linka). Sestaveny byly z ponechaných bivariátních modelů (tenké linky) obsahujících příslušný prediktor, kdy jejich predikce byly nejprve váženě agregovány v rámci jednotlivých algoritmů a následně mezi algoritmy podle jejich vah v rámci finálního ESM.],
  ) <fig:PK_response_all>
]

#heading(level: 3, outlined: false, numbering: none)[Společné prediktory]

#figure(
  image(
    "outputs/summary/figures/predictor_contributions/recent_noextrapol_weights_common/PK/heatmap.png",
    height: 40%,
  ),
  caption: [Relativní příspěvek jednotlivých prediktorů do finálního ESM. Jednotlivé příspěvky byly odvozeny z efektivních vah ponechaných bivariátních modelů ve finálním ensemble, přičemž váha každého bivariátního modelu byla rovným dílem rozdělena mezi oba prediktory.],
)

#figure(
  image("outputs/ESM/recent_noextrapol_weights_common/PK/OOF_prediction_common_grains.png", height: 30%),
  caption: [Krabicové grafy představují rozložení predikovaných hodnot mezi jednotlivými úrovněmi prostorového rozlišení. Predikce pro absence a presence jsou zobrazeny odděleně, přičemž barva reprezentuje dané prostorové rozlišení.],
)

#figure(
  response-curves-common-grid(
    "PK",
    columns: 3,
  ),
  caption: [Křivky odpovědí druhu _Primula kitaibeliana_ na měnící se podmínky prostředí napříč prostorovými rozlišeními. Tato jsou vyznačena barevně. Křivky vyjadřují změnu průměrné pravděpodobnosti výskytu druhu na gradientu daného prediktoru.],
) <fig:PK_response_common>

#heading(level: 3, outlined: false, numbering: none)[Časově extrapolovatelné prediktory ‒ 200 m]

#extrapol_proj_grid(
  species: "PK",
  grain: 200,
  caption: [Projekce pro nejúspěšnější ESM druhu _Primula kitaibeliana_ v rozlišení 200 m (Somersovo D: 0,839).],
)

#heading(level: 3, outlined: false, numbering: none)[Diskuse výsledků]

Pro modelování rozšíření _Primula kitaibeliana_ bylo v závislosti na prostorovém rozlišení dostupných 43 až 70 presenčních a 272 až 601 absenčních pozorování. Na rozdíl od ostatních studovaných druhů však všechny presence pocházely výhradně z Flora Croatica Database @flora_croatica_database, zatímco během vlastního terénního průzkumu nebyla zaznamenána ani jediná presence druhu. Tato struktura dat představuje zásadní interpretační omezení výsledků, jelikož jsou modely postaveny primárně na datech, která byla sebrána podle neznámé metodiky a v geograficky izolovaném prostoru.

Nápadným výsledkem byla mimořádně silná závislost diskriminační schopnosti modelů na prostorovém rozlišení. U časově extrapolovatelné větve vzrostlo Somersovo D z −0,137 při rozlišení 1000 m na 0,697 při 500 m a 0,839 při 200 m, zatímco při 100 m mírně pokleslo na 0,787. Obdobný, ještě výraznější trend vykazovaly modely se všemi dostupnými prediktory, kde Somersovo D vzrostlo z 0,433 při 1000 m na 0,690 při 500 m a 0,904 při 200 m, přičemž při 100 m zůstalo velmi vysoké (0,895). Význam samotného prostorového rozlišení podporuje také větev modelů založená na společné sadě prediktorů, v níž se Somersovo D měnilo z 0,514 přes 0,665 až na 0,895 při 200 m a při dalším zjemnění na 100 m se již nezvyšovalo. Zvláštní pozornost si v tomto případě zasluhuje záporný výsledek extrapolovatelné větve při rozlišení 1000 m, kdy souhrnné Somersovo D vyšlo -0,137. Tento výsledek je pravděpodobně částečně způsoben prostorově oddělenou cross-validací, kdy v některých bězích modelu odvozené vztahy nebyly schopny správně predikovat testovací část foldu, avšak při opakovaném průměrování (nejprve uvnitř jednoho algoritmu a následně mezi algoritmy, viz @fig:ESM), nebylo nikdy dosaženo hodnot $<0$ a tento výsledek emergoval až při výpočtu finálního Somersova D z vážených průměrných predikcí. Dalším zajímavým aspektem tohoto výsledku je, že ve větvích na společných prediktorech a na všech prediktorech dosahoval model již kladných výsledků (0,514, resp. 0,433). Ttyto modely byly trénovány na stejných observačních datech, včetně jejich identického rozdělení do CV foldů, a není tedy možné vysvětlit zápornou hodnotu Somersova D pouze rozložením observačních dat. Jedná se tedy o dosažitelnou hodnotu z hlediska modelovacího procesu, který je ale silným varováním, že výsledky modelů jsou zatíženy konkrétní volbou prediktorů, prostorovým rozložením pozorování (a jejich rozdělením do CV foldů) a perspektivou ‒ _grain_ ‒ z jaké na rozšíření druhu pohlížíme.

Silný nárůst výkonnosti směrem k 200 m je nicméně ekologicky zajímavý vzhledem k charakteru stanovišť druhu. _Primula kitaibeliana_ je popisována především z kamenitých pastvin a skalních štěrbin @zhang2004, tedy z prostorově omezených habitatů, jejichž signál může být při hrubé agregaci ztracen. Na druhou stranu další zjemnění ze 200 na 100 m již modelovou výkonnost nezlepšovalo, což odpovídá poznatku, že nejjemnější dostupné rozlišení nemusí být automaticky optimální @manzoor2018species.

U nejúspěšnějších modelů _Primula kitaibeliana_ se napříč modelovacími větvemi opakovala především vazba na poměrně úzce vymezenou kombinaci klimatických podmínek. Ve větvi založené na všech dostupných prediktorech patřily mezi nejvýznamnější proměnné _minimální měsíční průměr teplot v průběhu roku_ (bio06), _roční úhrn srážek_ (bio12) a _nejnižší měsíční úhrn srážek v průběhu roku_ (bio14), jejichž křivky vykazovaly zřetelná optima. Predikovaná vhodnost byla nízká při velmi chladných zimách, prudce vzrůstala ke středně nízkým zimním teplotám a při nejmírnějších podmínkách opět klesala. Obdobně byla nejvyšší vhodnost spojena s ročními srážkami přibližně kolem 1800–2100 mm a se středními hodnotami srážek nejsuššího měsíce, zatímco výrazně sušší i vlhčí podmínky byly hodnoceny jako méně vhodné. Ve větvi se společnými prediktory byly tato optima velmi konzistetní napříč všemi rozlišeními. Analogický obraz poskytovala i větev určená pro časové projekce, přestože zde byly použity jiné klimatické proměnné. Mezi nejvýznamnější patřily _průměrná teplota nejteplejšího čtvrtletí_ (bio10), _srážky nejchladnějšího čtvrtletí_ (bio19), _teplotní sezonalita_ (bio04) a _srážky nejteplejšího čtvrtletí_ (bio18). Vhodnost byla velmi nízká při nejchladnějších letních podmínkách a výrazně rostla směrem k relativně teplejším horským létům, zatímco u bio18 a bio19 byla nejvyšší převážně ve středních částech srážkových gradientů a při jejich nejvyšších hodnotách opět klesala. Velmi konzistentní byla současně silná preference kategorie 1 horninového substrátu zahrnující karbonátové a bazické horniny, která dobře odpovídá uváděnému výskytu druhu na vápencových stanovištích @zhang2004. Zároveň ale k výsledné podobě modelů významěji přispívaly prediktory _hloubka půdy_ a _krajinný pokryv_, jejichž výsledky nepředstavují ekologicky rozumně interpretovatelné odpovědi. Dle modelů vzrůstala vhodnost se zvětšující se hloubkou půdy a zároveň byla nejvhodněji klasifikována kategorie 1 krajinného pokryvu (_Tree cover_). Tento výsledek je v rozporu s dosavadní znalostí ekologie druhu uváděného z otevřených horských pastvin a skalních štěrbin @zhang2004.

Modely tedy charakterizovaly druh _Primula kitaibeliana_ jako vázaný na karbonátové podloží a poměrně úzce vymezenou část bioklimatických gradientů v jejich středech. Tato představa je slučitelná s doloženým rozšířením druhu, které je omezeno na disjunktní oblasti Velebitu a centrální Bosny a Hercegoviny. Nezodpovězenou otázkou však zůstává, nakolik zřetelná optima klimatických křivek představují skutečné fyziologické limity druhu. Chladnější a srážkově bohatší části gradientů jsou v použitých datech zastoupeny absencemi z centrálních Dinarid, zatímco všechny modelované presence pocházejí ze západního Chorvatska. Model tak nutně vysvětluje extrémější podmínky vyšších oblastí Dinarid jako pro druh nevhodné. Takový výsledek může tedy opravdu znamenat, že se druh vyhýbá klimaticky extrémějším lokalitám, ale stejně tak reálné může být vysvětlení, že druh nekolonizoval vyšší polohy kvůli omezené disperzi, případně stanovištní historii (_colonisation debt_).

Tento rozkol dobře ilustrují prostorové projekce odvozených vztahů. Současná projekce nejúspěšnějšího modelu se všemi dostupnými prediktory vymezuje rozsáhlé oblasti s vyšší vhodností napříč celým studovaným územím, avšak systematicky vynechává nejvyšší partie centrálních Dinarid. Právě v těchto oblastech probíhala značná část terénního průzkumu a v trénovacích datech jsou reprezentovány výhradně absencemi. Prostorový obraz tak odpovídá výše popsaným křivkám odpovědí: podmínky charakteristické pro nejvyšší a klimaticky extrémnější části Dinarid jsou modelem hodnoceny jako nevhodné, ale jak již bylo popsáno výše, těžko rozhodnout, zda nízká predikovaná vhodnost odráží skutečné ekologické limity druhu, jeho kolonizační dluh, nebo je artefaktem modelování podmíněným strukturou vstupních dat.

Časové projekce se u druhu _Primula kitaibeliana_ chovají odlišně od ostatních studovaných druhů. Projekce do LGM naznačuje změnu prostorového rozložení vhodných stanovišť, kdy vhodnější podmínky zůstávají zachovány zejména v horských masivech podél jadranského pobřeží, zatímco v kontinentálnější části studovaného území jejich zastoupení klesá. Naopak v jižní části studovaného území, zejména v Albánii, dochází k nárůstu predikované vhodnosti. Ještě výraznější odlišnost od ostatních studovaných druhů představuje projekce do holocénního klimatického optima. Nedochází zde k rozsáhlému úbytku vhodnosti a naopak některé vysokohorské oblasti centrálních Dinarid, které jsou v současné projekci hodnoceny jako nevhodné, se stávají vhodnějšími. Opět ale dochází u této projekce k nárůstu hodnot metriky Shape, jejíž nízké hodnoty jsou lokalizovány téměř výhradně podél pobřeží Jadranu, což snižuje důvěryhodnost predikované vhodnosti v centrálních Dinaridech.

Pro projekce do potenciálního budoucího klimatu modely nenaznačují plošný úbytek vhodných stanovišť, jako u jiných studovaných druhů, ale naopak zvýšení vhodnosti některých nejvyšších částí Dinarid, které jsou za současných podmínek hodnoceny jako nevhodné. Tento výsledek je tedy podobný projekci do HCO, avšak v případě budoucích projekcí nedosahuje metrika Shape tak vysokých hodnot. V tomto ohledu představuje _Primula kitaibeliana_ mezi studovanými druhy poměrně neobvyklý případ, jelikož u všech ostatních druhů budoucí projekce ukazují spíše zmenšování a fragmentaci vhodných stanovišť. Avšak při rychlosti současných klimatických změn a současném omezeném rozšíření druhu, jde jen těžko předpokládat, že by se druh do lokalit s potenciálním budoucím rozvojem vhodných stanovišť zvládl rozšířit.

#pagebreak(weak: true)
== _Phyteuma orbiculare_ a _Phyteuma pseudorbiculare_

#v(7pt)

V rámci této kapitoly jsou společně prezentovány výsledky pro oba druhy rodu _Phyteuma_. K tomuto uspořádání jsem přistoupil na základě nekonsensuálního přijetí obou druhů odbornou obcí a lepší čitelnosti, jelikož jsou oba druhy diskutovány společně. V rámci prezentace výsledků jsou neprve představeny výsledky pro druh _P. orbiculare_ (@chap:PO_results) a navazují výsledky pro druh _P. pseudorbiculare_ (@chap:PP_results).

=== _Phyteuma orbiculare_ <chap:PO_results>

#heading(level: 4, outlined: false, numbering: none)[Všechny prediktory ‒ 1000 m]

#figure(
  esm_shape_noextrapol(
    "PO",
    1000,
    colin: "all_selected",
  ),
  caption: [Vlevo projekce nejúspěšnějšího ESM pro druh _Phyteuma orbiculare_ v rozlišení 1000 m (Somersovo D: 0,728). Vpravo prostorová ditribuce metriky Shape pro data, na která byl model projektován.],
)

#[
  #show figure.where(kind: image): set block(breakable: true)

  #figure(
    response-curves-grid(
      "PO",
      1000,
      "complex",
      colinearity: "all_selected",
      extrapolation: "noextrapol",
      columns: 5,
    ),
    caption: [Křivky odpovědí druhu _Phyteuma orbiculare_ v rozlišení 1000 m. Vyjadřují změnu průměrné pravděpodobnosti výskytu druhu na gradientu daného prediktoru (plná linka). Sestaveny byly z ponechaných bivariátních modelů (tenké linky) obsahujících příslušný prediktor, kdy jejich predikce byly nejprve váženě agregovány v rámci jednotlivých algoritmů a následně mezi algoritmy podle jejich vah v rámci finálního ESM.],
  )
]

#heading(level: 4, outlined: false, numbering: none)[Společné prediktory]

#figure(
  image(
    "outputs/summary/figures/predictor_contributions/recent_noextrapol_weights_common/PO/heatmap.png",
    height: 40%,
  ),
  caption: [Relativní příspěvek jednotlivých prediktorů do finálního ESM. Jednotlivé příspěvky byly odvozeny z efektivních vah ponechaných bivariátních modelů ve finálním ensemble, přičemž váha každého bivariátního modelu byla rovným dílem rozdělena mezi oba prediktory.],
)

#figure(
  image("outputs/ESM/recent_noextrapol_weights_common/PO/OOF_prediction_common_grains.png", height: 30%),
  caption: [Krabicové grafy představují rozložení predikovaných hodnot mezi jednotlivými úrovněmi prostorového rozlišení. Predikce pro absence a presence jsou zobrazeny odděleně, přičemž barva reprezentuje dané prostorové rozlišení.],
)

#figure(
  response-curves-common-grid(
    "PO",
    columns: 3,
  ),
  caption: [Křivky odpovědí druhu _Phyteuma orbiculare_ na měnící se podmínky prostředí napříč prostorovými rozlišeními. Tato jsou vyznačena barevně. Křivky vyjadřují změnu průměrné pravděpodobnosti výskytu druhu na gradientu daného prediktoru.],
)

#heading(level: 4, outlined: false, numbering: none)[Časově extrapolovatelné prediktory ‒ 1000 m]

#extrapol_proj_grid(
  species: "PO",
  grain: 1000,
  caption: [Projekce pro nejúspěšnější ESM druhu _Phyteuma orbiculare_ v rozlišení 1000 m (Somersovo D: 0,778).],
)

=== _Phyteuma pseudorbiculare_ <chap:PP_results>

#v(7pt)

Pro prezentaci výsledků modelování druhu _Phyteuma pseudorbiculare_ jsem v rámci větve na všech prediktorech i větve na extrapolovatelných prediktorech vybral ESM v prostorovém rozlišení 200 m. Podrobné výstupy všech vytvořených modelů, včetně prostorových projekcí a bivariátních grafů metriky Shape, uvádím v druhové příloze (append_PP.pdf).

#heading(level: 4, outlined: false, numbering: none)[Všechny prediktory ‒ 200 m]

#figure(
  esm_shape_noextrapol(
    "PP",
    200,
    colin: "all_selected",
  ),
  caption: [Vlevo projekce nejúspěšnějšího ESM pro druh _Phyteuma pseudorbiculare_ v rozlišení 200 m (Somersovo D: 0,688). Vpravo prostorová ditribuce metriky Shape pro data, na která byl model projektován.],
)

#[
  #show figure.where(kind: image): set block(breakable: true)

  #figure(
    response-curves-grid(
      "PP",
      200,
      "complex",
      colinearity: "all_selected",
      extrapolation: "noextrapol",
      columns: 5,
    ),
    caption: [Křivky odpovědí druhu _Phyteuma pseudorbiculare_ v rozlišení 200 m. Vyjadřují změnu průměrné pravděpodobnosti výskytu druhu na gradientu daného prediktoru (plná linka). Sestaveny byly z ponechaných bivariátních modelů (tenké linky) obsahujících příslušný prediktor, kdy jejich predikce byly nejprve váženě agregovány v rámci jednotlivých algoritmů a následně mezi algoritmy podle jejich vah v rámci finálního ESM.],
  )
]

#heading(level: 4, outlined: false, numbering: none)[Společné prediktory]

#figure(
  image(
    "outputs/summary/figures/predictor_contributions/recent_noextrapol_weights_common/PP/heatmap.png",
    height: 40%,
  ),
  caption: [Relativní příspěvek jednotlivých prediktorů do finálního ESM. Jednotlivé příspěvky byly odvozeny z efektivních vah ponechaných bivariátních modelů ve finálním ensemble, přičemž váha každého bivariátního modelu byla rovným dílem rozdělena mezi oba prediktory.],
)

#figure(
  image("outputs/ESM/recent_noextrapol_weights_common/PP/OOF_prediction_common_grains.png", height: 30%),
  caption: [Krabicové grafy představují rozložení predikovaných hodnot mezi jednotlivými úrovněmi prostorového rozlišení. Predikce pro absence a presence jsou zobrazeny odděleně, přičemž barva reprezentuje dané prostorové rozlišení.],
)

#figure(
  response-curves-common-grid(
    "PP",
    columns: 3,
  ),
  caption: [Křivky odpovědí druhu _Phyteuma pseudorbiculare_ na měnící se podmínky prostředí napříč prostorovými rozlišeními. Tato jsou vyznačena barevně. Křivky vyjadřují změnu průměrné pravděpodobnosti výskytu druhu na gradientu daného prediktoru.],
)

#heading(level: 4, outlined: false, numbering: none)[Časově extrapolovatelné prediktory ‒ 200 m]

#extrapol_proj_grid(
  species: "PP",
  grain: 200,
  caption: [Projekce pro nejúspěšnější ESM druhu _Phyteuma pseudorbiculare_ v rozlišení 200 m (Somersovo D: 0,706).],
)

#heading(level: 3, outlined: false, numbering: none)[Společná diskuse druhů _P. orbiculare_ a _P. pseudorbiculare_]

Pro modelování rozšíření druhů _Phyteuma orbiculare_ a _Phyteuma pseudorbiculare_ bylo dostupných nejméně presenčních pozorování ze všech studovaných druhů. V závislosti na prostorovém rozlišení bylo pro _P. orbiculare_ dostupných 21 až 31 presencí a 251 až 570 absencí, zatímco pro _P. pseudorbiculare_ 20 až 22 presencí a 252 až 579 absencí a všechna tato pozorování pocházela z vlastního terénního průzkumu. Navzdory malému počtu pozorování vykazovaly modely obou druhů poměrně dobré diskriminační schopnosti. Somersovo D se v časově extrapolovatelné větvi pohybovalo mezi 0,627 a 0,778 u _P. orbiculare_ a mezi 0,565 a 0,706 u _P. pseudorbiculare_. Zajímavým rozdílem byla závislost výkonnosti na prostorovém rozlišení: zatímco u _P. orbiculare_ bylo ve všech třech modelovacích větvích dosaženo nejvyššího Somersova D při rozlišení 1000 m, u _P. pseudorbiculare_ byly nejúspěšnější modely při rozlišení 200 m. V časově extrapolovatelné větvi však byla výkonnost _P. pseudorbiculare_ při 1000 m velmi podobná (0,694 oproti 0,706). Toto poměrně ostré a konzistetní rozdělení výkonnosti je možné interpretovat dvojím způsobem. V prvním případě by se mohlo jednat o skutečnou ekologickou odpověď druhu na měnící se environmentální faktory, což by znamenalo, že _P. orbiculare_ na základě sebraných dat reaguje spíše na hrubším měřítku, zatímco pro _P. pseudorbiculare_ je jemnější diverzita environmnetálních dat schopná lépe vysvětlit její rozšíření. Na druhou stranu mohou tyto výsledky odrážet také specifické prostorové rozložení malého počtu pozorování. Zatímco u _P. orbiculare_ docházelo se zjemňováním prostorového rozlišení k nárůstu počtu presencí i absencí, u _P. pseudorbiculare_ narůstal téměř výhradně počet absencí. Změna prostorového rozlišení tak u obou druhů odlišným způsobem ovlivňovala nejen charakterizaci prostředí, ale také množství dostupné presenční a absenční informace. Vzhledem k pravděpodobnému souběžnému působení obou faktorů je obtížné posoudit, do jaké míry pozorované rozdíly ve výkonnosti modelů odrážejí skutečné ekologické rozdíly mezi oběma druhy.

U obou druhů byly při odpovídajícím prostorovém rozlišení a v rámci stejné modelovací větve použity totožné sady prediktorů, což umožňuje porovnávat mezi oběma druhy odvozené odpovědi na měnící se environmentální podmínky. Rozdíly mezi modely byly však zachovány v konkrétních ponechaných bivariátních modelech a v jejich relativních váhách a vnitřní struktura těchto modelů tedy zůstává odlišná, což je nevyvratitelným limitem takového srovnání. Zajímavým výsledkem, kterým se oba druhy rodu _Phyteuma_ vymykají ostatním studovaným druhům, je skutečnost, že zahrnutí časově nepřenositelných prediktorů nevedlo ‒ na rozdíl od ostatních studovaných druhů ‒ k systematickému zvýšení diskriminační schopnosti: u _P. orbiculare_ byla výkonnost této větve ve všech rozlišeních nižší než u časově extrapolovatelných modelů, zatímco u _P. pseudorbiculare_ došlo ke zlepšení pouze při 500 m.

Napříč modelovacími větvemi vykazovaly oba druhy podobný základní vztah ke klimatickým podmínkám. V časově extrapolovatelné větvi predikovaná vhodnost výrazně klesala s rostoucí _průměrnou teplotou nejteplejšího čtvrtletí_ (bio10), zatímco ve větvích na všech a na společných prediktorech obdobně klesala směrem k mírnějším zimám, reprezentovaným _minimální teplotou nejchladnějšího měsíce_ (bio06). Současně byly jako méně vhodné hodnoceny nejsušší části srážkových gradientů. Tento obraz doplňovala vyšší vhodnost travinného pokryvu (_landcover_ 30) a holého povrchu (_landcover_ 60) oproti stromovému pokryvu (_landcover_ 10). Oba modelované taxony tak byly v rámci studovaného území charakterizovány především vazbou na otevřená, chladnější a srážkově bohatší horská stanoviště. V odpovědích na horninový substrát oba druhy spojovala především nízká vhodnost silikátové kategorie (_bedrock_ 2), zatímco karbonátová (_bedrock_ 1) i smíšená (_bedrock_ 3) podloží byla z hlediska predikované vhodnosti příznivější.

Z hlediska klimatických proměnných docházelo opakovaně k nejzajímavějším rozdílům mezi druhy u šrážkových prediktorů. U _P. orbiculare_ měly v časově extrapolovatelné větvi nejvyšší příspěvek _srážky nejchladnějšího čtvrtletí_ (bio19), zatímco u _P. pseudorbiculare_ měly výrazně vyšší příspěvek _srážky nejteplejšího čtvrtletí_ (bio18). Obdobný rozdíl byl patrný i ve větvi se společnými prediktory, kde u _P. orbiculare_ více vystupoval _roční úhrn srážek_ (bio12), kdežto u _P. pseudorbiculare_ byly výrazněji zastoupeny _srážky nejsuššího měsíce_ (bio14). Srážkové křivky _P. pseudorbiculare_ současně vykazovaly výraznější lokální maxima a propady, zejména u bio14 a bio18, zatímco u _P. orbiculare_ po počátečním vzestupu vhodnost většinou zůstávala vysoká nebo dále rostla. Interpretace této členitosti je však problematická vzhledem k malému počtu presencí. Opakovaně vyšší příspěvek srážek teplé a suché části roku u _P. pseudorbiculare_ nicméně nabízí hypotézu, že tento druh preferuje stanoviště, která udržují vláhu i přes relativně sušší období. Má terénní zkušenost tuto domněnku do jisté míry podporuje, jelikož jsem _P. pseudorbiculare_ nalézal častěji v zapojené vegetaci s vyvinutou půdou a ve sníženinách podélně se spádnicí.

Vedle srážkových poměrů se druhy lišily také ve vztahu k půdním a topografickým prediktorům. Ve větvi se společnými prediktory dosahovala vhodnost pro _P. orbiculare_ širokého maxima ve střední části gradientu hloubky půdy, zatímco u _P. pseudorbiculare_ byla zvýšená především v mělčí až střední části gradientu a u hlubších půd výrazně klesala. Při rozlišení 100 m se druhy odlišovaly také reakcí na vnitřní _elevační variabilitu buňky_ (dem_sd), s jejímž růstem vhodnost pro _P. orbiculare_ vzrůstala, ale u _P. pseudorbiculare_ při vyšších hodnotách klesala. Důležitým faktem však nadále zůstává, že topografické prediktory měly ve všech modelech relativně menší příspěvek k finálnímu ESM modelu než prediktory klimatické.

Společné rysy odvozených vztahů byly patrné i v prostorových projekcích na současné podmínky./* Při jejich porovnání je třeba zohlednit rozdílné rozlišení nejúspěšnějších modelů obou druhů a sledovat také projekce při shodném grain. */ Oba druhy vykazovaly zvýšenou vhodnost v horském pásu centrálních Dinarid, s výrazným jádrem v oblasti Černé Hory a severní Albánie. U _P. orbiculare_ byl vyšší predikovaná vhodnost do této oblasti koncentrována, zatímco zbytek studovaného území byl predikován jako relativně málo vhodný. Tento výsledek působí poněkud nedůvěryhodně, jelikož známý areál tohoto druhu se rozkládá po velké části Evropy @tutin_4, včetně České republiky, kde je tento druh nalézán v planárním až submontánním stupni @kovanda2000phyteuma. Výsledky modelování tohoto druhu tak pravděpodobně představují ukázkový případ _niche truncation_, kdy v důsledku absence pozorování z určité části environmentálního prostoru dochází k neúplnému zachycení ekologické niky druhu @chevalier2022accounting. Pro druh _P. pseudorbiculare_ je soustředění vyšší predikované vhodnosti do vyšších poloh centrálních Dinarid očekávatelné. U tohoto druhu však modely také vymezovaly oblasti s vyšší vhodností v horských polohách severozápadní části studovaného území, zejména v časově extrapolovatelné větvi. Vzhledem k vágně formulovaným dosavadním znalostem o rozšíření tohoto druhu ‒ obvykle formulovaných jako "rostlina západního Balkánu" @tutin_4 ‒ je obtížné výsledné prostorové projekce kriticky konfrontovat s floristickou literaturou.

Podobnost obou druhů se promítala také do projekcí rozšíření vhodných podmínek v minulosti. Projekce do LGM naznačují oslabení současného výrazného jádra v jihovýchodní části Dinarid a naopak nárůst potenciálně vhodných podmínek v ostatních částech studovaného území. U druhu _P. orbiculare_ při tom bylo oslabení tohoto jádra slabší a doprovázené nárůstem predikované vhodnosti v níže položených vnitrozemských oblastech. Predikce pro druh _P. pseudorbiculare_ naopak ukazuje výrazně radikálnější ztrátu vhodných podmínek v nejvyšších polohách Dinarid se zvýšenou vhodností v severozápadní části studovaného území, tj. slovinském Krasu a navazujících oblastech Chorvatsko-Bosenských pohoří. Izolované ostrovy vyšší predikované vhodnosti se však nacházejí také v horském pásmu na jihozápadě Srbska. Chladnější klima tedy v těchto projekcích nevedlo k jednoduchému plošnému zvýšení vhodnosti, které by bylo možné očekávat pouze na základě klesající odpovědi na letní teplotu, ačkoli částečným vysvětlením by u druhu _P. pseudorbiculare_ mohla být vazba na relativně kontinentálnější klima, reprezentované vyšší predikovanou vhodností u vyšších hodnot klimatického prediktoru bio04 (_teplotní sezonalita_). Vedle teploty je proto třeba uvažovat také změny srážkových poměrů, na něž oba druhy vykazovaly výrazné odpovědi. Zejména zvýšení srážek v nejteplejším (bio18) i nejchladnějším (bio19) čtvrtletí mohlo přispívat k nárůstu vhodnosti v severozápadní části studovaného území. Naopak pokles srážek nejteplejšího čtvrtletí v jihovýchodních Dinaridech mohl příznivý účinek ochlazení tlumit a spolu se změnami teplotní sezonality přispívat k úbytku současného jádra vhodnosti. Projekce do období holocénního klimatického optima u obou druhů předpovídaly výrazné oslabení současné vhodnosti a převahu nízkých predikovaných hodnot. Výsledky tak naznačují, že v tomto období mohlo ddojít k zásadnímu úbytku vhodných stanovišť. Na druhou stranu jsou tyto projekce kozistentně zatíženy vysokými hodnotami metriky Shape, zejména v severní a vnitrozemské části studovaného území. Tato výraznější environmentální odlišnost od trénovacích dat omezuje jistotu, s jakou lze předpokládaný úbytek vhodných podmínek během HCO na základě výsledků modelu interpretovat/* a je tedy dobře možné, že druhy toto období přežívaly v refugiích, která mohla být facilitována lokálními topografickými podmínkami,případně činností člověka. */.

Také budoucí projekce obou druhů naznačovaly pokles vhodnosti patrný již v období 2041–2070. V tomto časovém řezu byly rozdíly mezi scénáři SSP poměrně malé a prostorové rozložení potenciálně vhodných stanovišť zůstávalo podobné. Výrazněji se scénáře rozcházely v pozdějším období 2071–2100: u scénáře SSP1-2.6 docházelo pouze k malým změnám, zatímco při SSP3-7.0 a zejména SSP5-8.5 docházelo k silnému úbytku potenciálně vhodných stanovišť. Intenzita úbytku predikované vhodnosti při tom byla výrazně vyšší u druhu _P. orbiculare_, kde projekce směrem ke konci století naznačovala úplné vymizení vhodných stanovišť, včetně významného poklesu vhodnosti v oblasti jihozápadních Dinarid. U _P. pseudorbiculare_ naproti tomu přetrvávaly rozsáhlejší oblasti slabé až střední vhodnosti také v severozápadní části studovaného území, a to i na konci století při SSP5-8.5. Výsledky tak naznačují podobný směr reakce na budoucí klimatické podmínky, avšak s rozdílným prostorovým průběhem a intenzitou.

Podobnosti i dílčí rozdíly v odvozených ekologických vztazích obou druhů jsou zajímavé také v kontextu jejich nejednotného taxonomického pojetí. Zatímco pojetí čeledi _Campanulaceae_ v Euro+Med PlantBase uznává _P. pseudorbiculare_ jako samostatný druh @castroviejo2010campanulaceae @tutin_4 @josifovic_6 a toto taxonomické pojetí podporují i studie postavené na molekulárních znacích @schneeweiss2013 @smycka2022tempo, databáze Plants of the World Online jej zahrnuje mezi synonyma _P. orbiculare_ @kew2026phyteuma. Možnost jeho zahrnutí do šířeji pojatého _P. orbiculare_ připouštějí také Dimopoulos et al. (2013 in #cite(<strid_flora_greece>, form: "prose")). Výsledky této práce naznačují značnou podobnost ekologických nároků obou taxonů, přestože opakované rozdíly v odpovědích na srážkové, půdní a topografické prediktory mohou poukazovat na určitou míru jejich ekologické diferenciace. Na druhou stranu jsou tyto výsledky postaveny na poměrně malém počtu pozorování, což omezuje možnost zobecnění odvozených odpovědí na environmentální gradienty. Zajímavým předmětem dalšího studia by proto bylo cílené porovnání stanovištních nároků obou taxonů, zejména jejich vztahu k dostupnosti vody, hloubce půdy a charakteru reliéfu, a posouzení, do jaké míry se jejich případná ekologická diferenciace shoduje s genetickou strukturou populací.

#pagebreak(weak: true)
== _Saxifraga blavii_

#v(7pt)

Pro prezentaci výsledků modelování druhu Saxifraga blavii jsem v rámci větve na všech prediktorech i větve na extrapolovatelných prediktorech vybral ESM v prostorovém rozlišení 1000 m. Podrobné výstupy všech vytvořených modelů, včetně prostorových projekcí a bivariátních grafů metriky Shape, uvádím v druhové příloze (append_SB.pdf).

#heading(level: 3, outlined: false, numbering: none)[Všechny prediktory ‒ 1000 m]

#figure(
  esm_shape_noextrapol(
    "SB",
    1000,
    colin: "all_selected",
  ),
  caption: [Vlevo projekce nejúspěšnějšího ESM pro druh _Saxifraga blavii_ v rozlišení 1000 m (Somersovo D: 0,65). Vpravo prostorová ditribuce metriky Shape pro data, na která byl model projektován.],
)

#[
  #show figure.where(kind: image): set block(breakable: true)

  #figure(
    response-curves-grid(
      "SB",
      1000,
      "complex",
      colinearity: "all_selected",
      extrapolation: "noextrapol",
      columns: 5,
    ),
    caption: [Křivky odpovědí druhu _Saxifraga blavii_ v rozlišení 1000 m. Vyjadřují změnu průměrné pravděpodobnosti výskytu druhu na gradientu daného prediktoru (plná linka). Sestaveny byly z ponechaných bivariátních modelů (tenké linky) obsahujících příslušný prediktor, kdy jejich predikce byly nejprve váženě agregovány v rámci jednotlivých algoritmů a následně mezi algoritmy podle jejich vah v rámci finálního ESM.],
  )
]

#heading(level: 3, outlined: false, numbering: none)[Společné prediktory]

#figure(
  image(
    "outputs/summary/figures/predictor_contributions/recent_noextrapol_weights_common/SB/heatmap.png",
    height: 40%,
  ),
  caption: [Relativní příspěvek jednotlivých prediktorů do finálního ESM. Jednotlivé příspěvky byly odvozeny z efektivních vah ponechaných bivariátních modelů ve finálním ensemble, přičemž váha každého bivariátního modelu byla rovným dílem rozdělena mezi oba prediktory.],
)

#figure(
  image("outputs/ESM/recent_noextrapol_weights_common/SB/OOF_prediction_common_grains.png", height: 30%),
  caption: [Krabicové grafy představují rozložení predikovaných hodnot mezi jednotlivými úrovněmi prostorového rozlišení. Predikce pro absence a presence jsou zobrazeny odděleně, přičemž barva reprezentuje dané prostorové rozlišení.],
)

#figure(
  response-curves-common-grid(
    "SB",
    columns: 3,
  ),
  caption: [Křivky odpovědí druhu _Saxifraga blavii_ na měnící se podmínky prostředí napříč prostorovými rozlišeními. Tato jsou vyznačena barevně. Křivky vyjadřují změnu průměrné pravděpodobnosti výskytu druhu na gradientu daného prediktoru.],
)

#heading(level: 3, outlined: false, numbering: none)[Časově extrapolovatelné prediktory ‒ 1000 m]

#extrapol_proj_grid(
  species: "SB",
  grain: 1000,
  caption: [Projekce pro nejúspěšnější ESM druhu _Saxifraga blavii_ v rozlišení 1000 m (Somersovo D: 0,693).],
)

#heading(level: 3, outlined: false, numbering: none)[Diskuse výsledků]

Pro modelování rozšíření _Saxifraga blavii_ bylo v závislosti na prostorovém rozlišení dostupných 53 až 88 presenčních a 219 až 513 absenčních pozorování, přičemž všechna pocházela z vlastního terénního průzkumu. Modely vykazovaly napříč všemi modelovacími větvemi poměrně dobrou diskriminační schopnost, přičemž nejvyššího Somersova D bylo vždy dosaženo při rozlišení 1000 m. Výkonnost modelů v rozlišení 200 m však byla ‒ zejména ve větvích se všemi a se společnými prediktory ‒ velmi podobná, zatímco výraznější pokles nastával až při rozlišení 100 m. Ačkoli se výkonnost modelů lišila, základní tvary odpovědí druhu na nejvýznamnější environmentální gradienty byly mezi jednotlivými velikostmi _grain_ poměrně stabilní. Napříč modelovacími větvemi se opakovala především vazba na chladné a srážkově bohaté horské prostředí. V časově extrapolovatelné větvi měly největší příspěvek _průměrná teplota nejteplejšího čtvrtletí_ (bio10), _srážky nejchladnějšího čtvrtletí_ (bio19), _srážky nejteplejšího čtvrtletí_ (bio18) a horninový substrát. Predikovaná vhodnost výrazně klesala s rostoucí letní teplotou, zatímco u obou srážkových proměnných byly vyšší hodnoty vhodnosti spojeny převážně se střední až vlhčí částí gradientu. Analogický obraz poskytovaly modely zahrnující všechny dostupné prediktory, v nichž dominovaly _minimální teplota nejchladnějšího měsíce_ (bio06), krajinný pokryv, _roční úhrn srážek_ (bio12) a horninový substrát. Také zde vhodnost prudce klesala směrem k mírnějším zimám a naopak rostla s ročním úhrnem srážek. Ve větvi se společnou sadou prediktorů byly tyto vztahy doplněny vysokým příspěvkem _srážek nejsuššího měsíce_ (bio14), přičemž tvary odpovědí bio06, bio12, bio14, krajinného pokryvu i podloží zůstávaly mezi rozlišeními velmi podobné. /*Při 200 m se mezi významnější prediktory ve větvi se všemi proměnnými zařadila také _roční teplotní amplituda_ (bio07), vyjazující nejvyšší vhodnost u vysokých hodnot teplotního rozsahu.*/ Odvozené reakce na gradienty prediktorů tak zachycují druh _Saxifraga blavii_ jako druh horských stanovišť reprezentovaných vyššími úhrny srážek a průměrně nižšími teplotami, což je v souladu se známým rozšířením.

Odpověď druhu na variabilitu krajinného pokryvu představu o ekologických preferencích druhu zajímavě doplňuje. Nejvyšší vhodnost byla spojena především s kategorií 30 (_Grassland_) a následně s kategorií 60 (_Bare/sparse vegetation_), zatímco zalesněná stanoviště dosahovala podstatně nižších hodnot. Vzhledem k tomu, že v literatuře je druh charakterizován jako vázaný na disturbovaná horská stanoviště, skalky, sutě a skalní štěrbiny, je modelem predikovaná vhodnost v kategorii 60 (_Bare/sparse vegetation_) věrohodným výsledkem. V případě vysoké predikované vhodnosti u kategorie 30 (_Grassland_) se pravděpodobně jedná o vliv prostorového rozlišení @moudry2023scale. Druh _Saxifraga blavii_ se nevyskytuje přímo v zapojených trávnících, ale v malých disturbovaných ploškách, které jsou pod rozlišovací schopností jakéhokoliv z využitých prostorových rozlišení, včetně originálních dat krajinného pokryvu (10 m, @landcover_data). Tato představa je podpořena mou terénní zkušeností z rozlehlých horských plató masivu Sinjajevina.

/*Murbeck (1891) ji popisoval jako rozšířenou v alpinském stupni vysokých hor jižní Bosny a Hercegoviny a uváděl ji z lokalit přibližně mezi 1600 a 2000 m n. m. Takové prostředí kombinuje nízké teploty s omezenou konkurencí zapojené vegetace a vysokou prostorovou heterogenitou substrátu. Vysokohorská vegetace Dinarid je ostatně tvořena nejen alpinskými trávníky, ale také rozsáhlým souborem azonálních skalních štěrbin a suťových společenstev, jejichž rozložení je silně strukturováno geologií, reliéfem a klimatem (Redžić 2012).*/

Zvlášť zajímavý je v kontextu ekologické interpretace opakovaně vysoký příspěvek horninového substrátu. Model jednoznačně hodnotil jako nejvhodnější kategorii 1, která při použité reklasifikaci zahrnuje především karbonátové a další bazické horniny. To dobře odpovídá nálezům druhu na vápencových vysokohorských masivech i popisované stanovištní ekologii @josifovic_4. Na druhou stranu, v literatuře existuje i nález, který obligátní vazbu na karbonáty popírá: #cite(<novak1927ad>, form: "prose") zaznamenal početnou populaci v puklinách serpentinitových skal na severně orientovaném svahu hory Crni vrh nedaleko Zlatiboru v přibližně 870 metrech nad mořem. Tento nález tak, navzdory svému stáří, rozporuje publikovanou vazbu druhu na vápencová bezlesá stanoviště a poukazuje na případnou širší ekologickou amplitudu druhu.

Prostorové projekce současné vhodnosti vymezují především horské masivy centrálních a jihovýchodních Dinarid a navazujících pohoří, zatímco nížiny a většina pobřežních oblastí jsou hodnoceny jako nevhodné. Ostrůvkovité rozložení predikovaných vhodných habitatů je očekávatelné vzhledem k rozložení alpina v horách západního Balkánu a k výše popsaným odpovědím druhu na gradienty prediktorů. Z časových projekcí je biogeograficky nejzajímavější výrazné rozšíření vhodných podmínek během posledního glaciálního maxima. Na rozdíl od současné predikované distribuce model předpovídá široký spojitý pás vyšší vhodnosti napříč větší částí Dinarid. Vzhledem k velmi silné negativní odpovědi na letní teplotu je pravděpodobným vysvětlením sestup klimaticky vhodných podmínek do nižších poloh a jejich rozšíření mimo dnešní alpinské ostrůvky @holderegger2009discussion @ronikier2023high. Podobné elevační posuny jsou předpokládány také u jiných západobalkánských vysokohorských endemitů. Na příklad u _Cerastium dinaricum_ byly klimatické oscilace spojené s výškovými posuny označeny za jeden z procesů formujících dnešní fragmentovaný areál a studie dalších balkánských alpinských druhů ukazují existenci více horských refugií a dlouhodobě izolovaných evolučních center @kutnjak2014escaping.

Opačný obraz přináší projekce do holocenního klimatického optima, při níž predikovaná vhodná stanoviště ze studované oblasti téměř kompletně mizí. Takto silná reakce je dobře slučitelná s prudkým poklesem vhodnosti při vyšších letních a zimních teplotách. Vedle přímého klimatického omezení mohl rovněž důležitou roli hrát rozvoj lesní vegetace a obecný ústup bezlesých stanovišť. Na druhou stranu, v krajině pravděpodobně zůstala i stanoviště otevřená, která umožnila přežívání populací. Rozsah modelovaného ústupu je třeba hodnotit obezřetně navíc kvůli vysokým hodnotám Shape ve většině studovaného území. Tento výsledek naznačuje, že environmentální podmínky HCO jsou vzdáleny environmentálním podmínkám použitým pro trénování modelu a tudíž dochází k větší míře extrapolace odvozených vztahů.

Rovněž budoucí projekce ukazují postupný ústup vhodných podmínek, jehož intenzita je však spojena spíše s emisním scénářem než časovým řezem. Rozdíly mezi SSP1-2.6, SSP3-7.0 a SSP5-8.5 jsou výraznější než rozdíly mezi obdobími 2041–2070 a 2071–2100 v rámci stejného scénáře. Se zvyšující se intenzitou scénáře zároveň v horských oblastech roste hodnota Shape, takže právě predikce nejsilnějšího úbytku jsou současně založeny na vyšší míře extrapolace. Ekologicky lze očekávaný ústup spojit s pravděpodobnou změnou charakteru jeho stanovišť. Dlouhodobá sledování evropských hor ukazují při oteplování nárůst vegetačního pokryvu a pronikání druhů nižších vegetačních stupňů do vysokohorského prostředí. Přímo na vápencových alpinských sutích v Apeninách byl zaznamenán nárůst montánních a subalpinských druhů a keříčků @frate2018climate. Současně však členitý skalní reliéf vytváří jemnou mikrostanovištní mozaiku a chladná mikrorefugia mohou některým alpinským rostlinám umožnit lokálně přetrvávat i tam, kde se makroklimatické podmínky stanou méně příznivými @scherrer2011topographically. Budoucí projekce je proto vhodné interpretovat jako předpokládané zmenšování regionálního klimatického prostoru vhodného pro druh než jako přímou předpověď zániku jednotlivých populací.

== Metodologická diskuse
=== Výskytová data a prostorové rozlišení

#v(7pt)

Jedním z hlavních úskalí při sestavování modelů rozšíření studovaných druhů byl poměrně malý počet dostupných presenčních pozorování vzhledem k rozloze a environmentální heterogenitě studovaného území. Současně však cílem této práce bylo postihnout ekologii jednotlivých druhů v kontextu co možná nejširšího spektra environmentálních faktorů a nebylo tedy žádoucí omezovat počet vstupních prediktorů pouze z důvodu nedostatečného množství výskytových dat. V tomto ohledu se metoda ESM @lomba_2010 @breiner_2015 ukázala jako vhodný nástroj, jelikož mi i u druhů s malým počtem dostupných pozorování umožnila sestavit modely zahrnující poměrně velké množství environmentálních prediktorů. Výsledné modely přitom u většiny studovaných druhů vykazovaly relativně dobrou diskriminační schopnost, a to i při využití prostorových CV foldů, jejichž použití zpravidla vede k nižšímu ‒ avšak realističtějšímu ‒ odhadu predikční výkonnosti @bahn_2013 @roberts_2016. Daní za možnost využití většího množství prediktorů je nicméně omezení komplexity dílčích modelů, v nichž je odpověď druhu na podmínky prostředí vždy posuzována pouze v kontextu dvou environmentálních prediktorů, a není tedy možné explicitně zachytit komplexnější interakce mezi větším množstvím faktorů prostředí @breiner_2015.

Zajímavá je v kontextu použité metody ESM skutečnost, že se vyšší počet dostupných presencí nepromítal do vyšší diskriminační schopnosti výsledných modelů. Naopak u druhu _Gentiana tergestina_, pro nějž bylo dostupné zdaleka největší množství presenčních pozorování (242 presencí v rozlišení 100 m), bylo konzistentně dosahováno nejnižších hodnot Somersova D. Tento výsledek neodpovídá obecnému trendu popsanému v práci #cite(<wisz2008effects>, form: "prose"), jejíž autoři však vedle poklesu průměrné predikční výkonnosti modelů se snižujícím se počtem pozorování zaznamenali také nárůst variability výkonnosti mezi jednotlivými druhy a algoritmy. Právě tato mezidruhová variabilita tak může být vysvětlením pozorovaného poklesu predikční výkonnosti. Pro posouzení vztahu mezi množstvím dostupných pozorování a výkonností modelů by tudíž bylo vhodné obdobným způsobem modelovat větší spektrum druhů s variabilnějším počtem pozorování, případně provést opakované modelování stejného druhu, ale s experimentálně upraveným počtem vstupních dat @wisz2008effects. Určitou roli mohlo v tomto ohledu hrát také přiřazení vah jednotlivým pozorováním, kterým jsem vyrovnal souhrnný příspěvek presencí a absencí k fitování modelů a relativně tak zvýšil vliv jednotlivých presencí u druhů s menším počtem pozorování.

Počet pozorování však v rámci této práce nebyl pouze druhově specifickou charakteristikou, ale měnil se také v závislosti na zvoleném prostorovém rozlišení. Zjemňováním rozlišení bylo možné nejen lépe postihnout lokální variabilitu prostředí, ale také zachovat větší množství výskytových pozorování, která při hrubších rozlišeních splývala v rámci jedné buňky. Ani v tomto případě se však možnost využití většího množství pozorování a detailnější informace o prostředí nepromítala konzistentně do vyšší výkonnosti modelů. U několika studovaných druhů naopak docházelo při přechodu k nejjemnějšímu testovanému rozlišení k poklesu diskriminační schopnosti modelů, přestože právě toto rozlišení přibližně odpovídalo prostorovému měřítku, na němž jsem prováděl terénní sběr dat. Výsledky modelovací větve založené na společných prediktorech tak podporují představu, že pro modelování rozšíření druhů neexistuje univerzálně vhodná velikost _grain_ (viz @tab:noextrapol_common_result_table) @guisan2007sensitivity @moudry2023scale. Na základě dosavadních poznatků by přitom bylo možné předpokládat, že nejlepších výsledků bude dosaženo při rozlišení odpovídajícím prostorovému měřítku, na němž druh skutečně reaguje na podmínky prostředí. Tuto představu podporují výsledky studie #cite(<connor2018effects>, form: "prose"), v níž se při modelování rozšíření virtuálních druhů podařilo nejvěrohodněji rekonstruovat prostorové rozložení vhodnosti stanovišť při využití stejného prostorového rozlišení, na němž byly původně definovány jejich ekologické odpovědi. V kontextu této představy jsou tyto výsledky práce poměrně překvapivé. Zatímco u druhu _Primula kitaibeliana_ docházelo se zmenšující se velikostí _grain_ k výraznému nárůstu diskriminační schopnosti, u _Saxifraga blavii_ a _Phyteuma orbiculare_ bylo nejvyšších hodnot Somersova D dosaženo při nejhrubším testovaném rozlišení. Zajímavý je tento výsledek především u _S. blavii_, jelikož vzhledem k vazbě druhu na maloplošná disturbovaná stanoviště bych na základě terénní zkušenosti očekával spíše opačný trend. Je však možné, že ani nejjemnější testované rozlišení nebylo dostatečné k zachycení podmínek těchto mikrostanovišť a hrubší modely lépe vystihovaly širší klimatické podmínky výskytu druhu. Na závěr je však také nutné zdůraznit, že rozdíly mezi diskriminačními schopnostmi modelů v jednotlivých úrovních _grain_ nebyly korektně statisticky testovány a také nebyl ošetřen vliv počtu pozorování.

Tyto výsledky také poukazují na další vlastnost zjemňování prostorového měřítka, asice že se se změnou prostorového rozlišení měnil informační obsah pouze části environmentálních prediktorů. Zjemňováním rozlišení bylo možné postihnout větší část topografické variability a lépe zachytit maloplošné kategorie krajinného pokryvu, zatímco u klimatických proměnných nedocházelo k obohacení o novou informaci. Z křivek odpovědí jednotlivých druhů na gradienty společných prediktorů je patrné, že se zmenšující se velikostí _grain_ bylo možné postihnout širší spektrum hodnot topografických proměnných. Avšak ani zahrnutí větší části topografické variability u většiny studovaných druhů nevedlo k odvození výraznějších vztahů: křivky odpovědí nadále vykazovaly převážně plochý průběh. Tento výsledek může být způsoben nedostatečně jemným prostorovým rozlišením, kdy druhy reagují na menší škále, než postihují prediktory v modelu @moudry2023scale, a také neschopností použitých topografických prediktorů přímo vystihnout ekologicky relevantní vlastnosti stanoviště.

Pro hlubší porozumění vlivu prostorového měřítka na výslednou podobu SDM by tedy bylo vhodné upravit experimentální uspořádání této části práce tak, aby bylo možné posuzovat vliv velikosti _grain_ nezávisle na ostatních měnících se charakteristikách modelovacího procesu, jako je počet a prostorová distribuce výskytových pozorování, informační obsah jednotlivých prediktorů či předem stanovené uspořádání CV foldů. Vhodným nástrojem pro studium tohoto fenoménu se jeví modelování virtuálních druhů, které umožňuje nejen izolovat vliv jednotlivých výše zmíněných faktorů, ale také posoudit schopnost modelu rekonstruovat předem definovanou odpověď druhu na prostředí @connor2018effects. Na druhou stranu však vyvstává otázka, zda je vůbec žádoucí snažit se postihnout ekologii druhu na jediné prostorové škále. Alternativu v tomto ohledu představuje hierarchické modelování, které umožňuje zohlednit působení environmentálních faktorů na různých prostorových škálách v rámci jediného modelovacího procesu. Na příklad #cite(<mertes2020hierarchical>, form: "prose") pomocí tohoto přístupu hledali prostorové měřítko, na jehož úrovni je možné nejlépe postihnout odpověď studovaného druhu na podmínky prostředí, přičemž od tohoto měřítka odlišovali měřítko, na němž byla posuzována globální obsazenost prostoru. Poněkud odlišný přístup zvolili #cite(<lomba_2010>, form: "prose"), kteří nejprve na hrubé prostorové škále vymezili klimaticky vhodné oblasti a následně v rámci vybraného území pomocí jemnějších a ekologicky specifičtějších prediktorů zpřesnili odhad rozšíření vhodných stanovišť. Právě druhý ze zmíněných přístupů se jeví jako zajímavý v kontextu modelování rozšíření alpinských rostlin, kdy lze odlišit faktory limitující rozšíření druhu na úrovni jednotlivých pohoří od faktorů rozhodujících o vhodnosti konkrétních mikrostanovišť.

Při posuzování vhodnosti jednotlivých modelovacích přístupů je však vedle samotné diskriminační schopnosti výsledných modelů důležité hodnotit také jejich schopnost věrohodně zachytit odpovědi druhů na měnící se podmínky prostředí. Zatímco na příklad u _Gentiana dinarica_ a _Saxifraga blavii_ byly základní tvary křivek odpovědí na nejvýznamnější klimatické prediktory napříč prostorovými rozlišeními poměrně konzistentní a ekologicky relativně dobře interpretovatelné, u druhu _Gentiana tergestina_ vykazovaly často nepravidelné průběhy s lokálními optimy. Na základě odvozených vztahů v rámci modelů SDM však není možné posoudit, zda jsou tyto nepravidelnosti artefaktem vzniklým v důsledku struktury vstupních dat, zvolených prediktorů či modelovacích algoritmů, nebo zda je druh skutečně z části gradientu kompetičně vyloučen. Pro přesnější poznání fyziologických limitů jednotlivých druhů a posouzení přímého vlivu konkrétních faktorů prostředí by bylo zapotřebí provést kontrolované laboratorní či terénní experimenty @guisan2000predictive. Předností modelů SDM je tedy možnost získat alespoň rámcovou představu o ekologických nárocích druhu na základě již dostupných výskytových dat a environmentálních prediktorů bez nutnosti provádět finančně náročnější experimenty. V ohledu tohoto využití modelování tak zásadní roli hraje reprezentativnost dostupných výskytových dat, a to nejen z hlediska pokrytí geografického prostoru, ale především prostoru environmentálního @chevalier2022accounting @radomski2022poorlyknownspecies. Kvalita a reprezentativnost vstupních dat tak nakonec určují, do jaké míry je pomocí SDM vůbec možné ekologii druhu věrohodně popsat.

=== Prediktory

#v(7pt)

Vedle kvality výskytových dat je pro sestavení věrohodného modelu rozšíření druhu zásadní také kvalita environmentálních prediktorů. Tu je nutné posuzovat z několika hledisek, mezi něž patří prostorové rozlišení, přesnost hodnot, ekologická relevance a interpretovatelnost a také časová přenositelnost. Tyto vlastnosti spolu nemusejí nutně pozitivně korelovat a výběr vhodných prediktorů je tak do značné míry podmíněn účelem modelování @guisan2000predictive @austin2002spatial. V případě modelování rozšíření druhů v horském prostředí je navíc obzvlášť problematické prostorové měřítko, v němž jsou dostupné datové podklady schopny zachytit heterogenitu prostředí @moudry2023scale.

Základním úskalím standardních SDM je skutečnost, že značná část běžně využívaných environmentálních prediktorů je sama produktem modelování. Především klimatické prediktory, které se v této práci ukázaly být pro většinu studovaných druhů významné, jsou zatíženy nejistotou vycházející z metod jejich konstrukce a následného zjemňování prostorového rozlišení. Na příklad #cite(<rentier_2025>, form: "prose") ve srovnávací práci ukázali, že ani metodologicky propracované klimatické datasety s relativně jemným prostorovým rozlišením nemusejí v horském prostředí poskytovat věrohodnější odhady než podstatně jednodušší přístupy. Výsledky této studie poukázaly na skutečnost, že při rekonstrukci míry ochlazení během LGM vykazoval dataset CHELSA-TraCE21k ‒ využitý v této práci ‒ v horských oblastech větší odchylky od paleoekologických proxy záznamů než jednoduchá metoda _global grid cooling_, založená na snížení současných lokálních teplot o globální odhad glaciálního ochlazení. Nejistota spojená s konstrukcí klimatických prediktorů se tak nutně promítá i do úrovně, na které je možné ekologické vztahy a projekce zobecňovat. Míra shody mezi jednotlivými klimatickými datasety je navíc v horském prostředí zpravidla vyšší u teplotních než u srážkových prediktorů, jejichž konstrukci komplikuje vliv reliéfu na lokální atmosférickou cirkulaci @bobrowski_2017 @fierke_2024. Vedle samotné přesnosti klimatických prediktorů je však nutné zohlednit i jejich původní prostorové rozlišení. Klimatické podklady s rozlišením cca 1 km mohou být dostačující pro charakterizaci klimaticky podmíněných změn rozšíření vhodných stanovišť na regionální úrovni, avšak pro studium ekologických nároků horských rostlin v rámci jednotlivých horských masivů či svahů je tento _grain_ příliš hrubý. Tento rozkol mezi regionálně charakterizovaným klimatem a skutečnými podmínkam, které na rostliny působí, demonstrovali #cite(<scherrer2011topographically>, form: "prose"), jejichž výsledky ukazují, že podmínky, které v horském prostředí skutečně ovlivňují přežívání populací rostlin, se mohou výrazně lišit i mezi bezprostředně sousedícími mikrostanovišti.

Obdobným problémem jsou zatíženy také půdní prediktory, které v případě použitého datasetu SoilGrids250m představují ‒ podobně jako klimatické datasety ‒ prostorové interpolace půdních vlastností na základě dostupných lokálních půdních pozorování a dalších environmentálních proměnných @soilgrids_250m. Konkrétním příkladem možných důsledků nedostatečného zachycení mikrostanovištní variability je odvozená odpověď druhu _Primula kitaibeliana_ na prediktor _depth_to_bedrock_ (hloubka k horninovému podloží, @fig:PK_response_all). Narůstající vhodnost podmínek se zvyšující se hloubkou k podloží je v rozporu s terénními pozorováními druhu, jehož výskyty jsou typicky vázány na skalní stanoviště s jen minimálně vyvinutou půdou. Odvozená odpověď je tak pravděpodobně alespoň do určité míry artefaktem nedostatečného prostorového rozlišení @moudry2023scale či nepřesností použitého prediktoru způsobenou interpolačním procesem. 

Přesnost odhadů environmentálních podmínek je obecně závislá na dostupnosti a prostorovém rozmístění primárních terénních dat, které jsou v rámci Evropy značně nerovnoměrné. Oblast západního Balkánu je v tomto ohledu poměrně problematická a ve srovnání s členskými státy Evropské unie zaostává. Dobře tento stav ilustruje geografický rozsah řady datových produktů poskytovaných Evropským centrem pro půdní data (ESDAC), které jsou vytvářeny primárně pro území Evropské unie a oblast studovaná v této práci v nich často chybí. Postupně však dochází i k rozšiřování některých monitorovacích programů na území západobalkánských států, jako na příklad rozšíření programu LUCAS Soil @ariasnavarro2026LUCAS_Balkans. Podobné iniciativy představují významný krok ke zlepšení dostupnosti environmentálních dat v regionu a mohou v budoucnu umožnit detailnější analýzy v celoevropském kontextu.

V současné době již používaným perspektivním zdrojem environmentálních prediktorů jsou také data pocházející z dálkového průzkumu Země (DPZ), jejichž zásadní výhodou je možnost získávat prostorově souvislé informace založené na přímém pozorování zemského povrchu, a to i v oblastech s omezenou dostupností terénních měření. Řada těchto datových produktů je dnes navíc volně dostupná v téměř globálním rozsahu. V rámci této práce jsem se dotkl těchto datových podkladů pouze omezeně, sice v podobě digitálního modelu terénu Copernicus DEM @copernicus_DEM a krajinného pokryvu ESA WorldCover @landcover_data. Ačkoliv studované druhy obecně nevykazovaly výrazné odpovědi na většinu topografických proměnných, značnou výhodou těchto dat je možnost odvozovat široké spektrum charakteristik reliéfu. Další možnosti charakterizace prostředí poskytují v tomto ohledu multispektrální družicové snímky, na jejichž základě lze odvozovat charakteristiky vegetačního pokryvu, fenologie či vodního režimu stanovišť. Navíc na lokální úrovni umožňuje využití bezpilotních letounů vybavených multispektrálními či laserovými senzory získávání prostorově detailnějších dat, a to až na úrovni centimetrů. Vzhledem k časové, finanční a výpočetní náročnosti pořizování a zpracování takových dat je však jejich využití zpravidla omezeno na relativně malá území @wiman2025remote.

Značný potenciál dat DPZ spočívá především v krátkém intervalu jejich akvizice, který umožňuje sledovat dynamiku prostředí i v průběhu jediné vegetační sezóny. Rozvíjí se proto jejich využití v praktické ochraně přírody, zejména v rámci monitoringu stavu stanovišť a vyhodnocování dopadů managementových zásahů (např. #cite(<wiman2025remote>, form: "prose")). Využití prediktorů odvozených z DPZ je však zkoumáno i v kontextu modelování rozšíření druhů. #cite(<poncefontela2021armeria>, form: "prose") například demonstrovali možnost modelovat rozšíření úzce rozšířených rostlinných endemitů hadcových substrátů výhradně na základě charakteristik sezónní dynamiky prostředí odvozených z multispektrálních snímků Sentinel-2. Na druhou stranu #cite(<schwager2021remote>, form: "prose") při modelování rozšíření alpinských rostlin kombinovali tradiční environmentální prediktory s vegetačním indexem NDVI a povrchovou teplotou, přičemž zahrnutí prediktorů DPZ vedlo pouze k mírnému zlepšení predikční výkonnosti modelů.

Ačkoli přesnost a prostorová detailnost dat DPZ jsou nespornou výhodou těchto prediktorů, ekologická relevance je již problematičtější. Zatímco klimatické či půdní charakteristiky lze relativně snadno vztáhnout k fyziologickým nárokům rostlin, interpretace jejich odpovědí na spektrální či odvozené strukturní charakteristiky prostředí může být obtížnější @austin2002spatial. Významnou limitací dat z DPZ je také jejich časová přenositelnost, neboť zachycují konkrétní stav prostředí v době pořízení snímku a modely, které jsou na nich natrénované se tudíž nehodí k časově orientovaným projekcím. Pro hlubší poznání ekologických nároků studovaných druhů by se proto jako perspektivní jevilo propojení modelování na několika prostorových úrovních. Zatímco na regionální úrovni by bylo možné nadále využívat globálně dostupné klimatické prediktory k posouzení dlouhodobé dynamiky rozšíření vhodných podmínek, na lokální úrovni by bylo možné s využitím detailních dat DPZ a terénních měření zkoumat charakteristiky konkrétních mikrostanovišť, jejichž variabilitu regionální modely nebyly schopny dostatečně postihnout. Určitou praktickou limitací využití těchto dat však zůstává značná datová a výpočetní náročnost jejich zpracování, zejména při práci s rozsáhlými multispektrálními časovými řadami kombinujícími vysoké prostorové a časové rozlišení.

=== Limitace projekcí

#v(7pt)

Při sestavování modelů SDM dochází ke kumulaci nejistot, které vycházejí nejen z kvality výskytových dat a samotného modelovacího procesu, ale také ze skutečnosti, že environmentální prediktory často samy představují výstupy jiných modelů @soley_2024_TOPTENHAZARDS. Při časové projekci odvozených vztahů pak navíc vznikají další roviny nejistoty. První z nich vychází z omezené schopnosti globálních klimatických modelů věrohodně charakterizovat minulé či budoucí podmínky prostředí @araujo_2007. Druhá spočívá v samotném předpokladu časové stability ekologických nároků druhu (_niche conservatism_), které se však mohou v důsledku evolučních procesů měnit @niche_conservatism @pearman2008niche. Třetí, neméně významnou rovinou je proměnlivost biotických interakcí. I za předpokladu stability fundamentální niky druhu se totiž může jeho pozorovaná odpověď na abiotické podmínky prostředí v čase měnit v důsledku proměn druhového složení společenstev, jichž je součástí @soberon2005interpretation.

//jSDM

Význam těchto předpokladů v kontextu alpinské vegetace dobře ilustruje experimentální studie #cite(<alexander2015novel>, form: "prose"), jejíž autoři prostřednictvím přesazování alpinských rostlin a celých rostlinných společenstev podél elevačního gradientu ve švýcarských Alpách simulovali různé scénáře reakce vegetace na klimatickou změnu. Negativní vliv kompetice s druhy z nižších elevačních stupňů na růst alpinských rostlin byl zpravidla výraznější než vliv samotného oteplení při zachování původního druhového složení společenstva. Pro přežívání populací alpinských druhů tedy může být zásadní nejen jejich vlastní reakce na měnící se klima, ale také rychlost a způsob, jakým na tuto změnu reagují ostatní druhy společenstva. Právě tuto dynamiku však použité modely SDM nejsou schopny postihnout, ačkoli určitou perspektivu v tomto ohledu představují modely JSDM (_joint species distribution models_), které umožňují při modelování rozšíření jednotlivých druhů zohlednit také jejich vzájemné asociace @pollock2014understanding. Výsledné časové projekce standardních SDM je tedy důležité interpretovat spíše jako hypotetické scénáře rozšíření vhodných stanovišť za předpokladu časové stability odvozených ekologických vztahů a správnosti použitých klimatických modelů než jako přímé rekonstrukce či předpovědi areálů jednotlivých druhů.

Zajímavým rozšířením této práce by v kontextu omezené možnosti empirické validace časových projekcí mohlo být využití paleoekologických dat, jejichž prostřednictvím lze u některých druhů posoudit realističnost projekcí v čase @pearman2008prediction @svenning_LGM_modelling. V případě druhů studovaných v této práci by vzhledem k omezené možnosti taxonomické determinace fosilních pylových zrn bylo pravděpodobně obtížné využít tato data k přímé validaci jednotlivých druhových projekcí. Avšak na základě paleoekologických záznamů by bylo možné alespoň rámcově rekonstruovat charakter tehdejší vegetace a konfrontovat prostorové projekce vhodnosti stanovišť s dostupnými poznatky o historickém výskytu bezlesých společenstev.

=== Environmentální extrapolace

#v(7pt)

Ačkoliv v rámci mých dat nebylo možné empiricky ověřit časovou přenositelnost odvozených ekologických vztahů, prostřednictvím metriky Shape @shape_2023 bylo možné alespoň posoudit, do jaké míry se jednotlivé projekce opírají o vztahy odvozené v rámci prozkoumaného environmentálního prostoru. Zajímavé jsou v tomto ohledu především rozdíly mezi projekcemi do jednotlivých historických období. Zatímco environmentální podmínky LGM byly obecně bližší podmínkám zastoupeným v trénovacích datech, při projekci do HCO docházelo k výraznému nárůstu hodnot Shape napříč studovaným územím s extrémy v nížinné severovýchodní části studované oblasti. V kontextu ekologie studovaných druhů je tento výsledek poměrně očekávatelný, jelikož chladnější glaciální klima může v nižších polohách vytvářet podmínky analogické těm, které jsou v současnosti realizovány v horských oblastech, v nichž probíhala většina sběru výskytových dat. Z hlediska budoucích projekcí docházelo k obecnému nárůstu metriky Shape ve vzdálenější budoucnosti a se zvyšující se intenzitou scénáře SSP.

Na prostorový a časový vývoj hodnot Shape lze v kontextu této práce nahlížet ze dvou perspektiv. Z metodologického hlediska spočívá přínos této metriky především v možnosti prostorově explicitně identifikovat oblasti, v nichž jsou výsledky projekcí založeny na extrapolaci odvozených vztahů, a odlišit tak jednu z mnoha složek nejistoty, kterými jsou časové projekce modelů SDM zatíženy. Vzhledem k tomu, že metrika Shape používá presence i absence, vstupují do jejího výpočtu u všech druhů identická výskytová data (mimo druhů _Gentiana tergestina_ & _Primula kitaibeliana_, u kterých jsou dostupné i databázové výskyty, které nebyly považovány za absence pro všechny ostatní druhy, viz @chap:get_occur_ready) a rozdíly mezi jednotlivými druhy tedy pravděpodobně do značné míry souvisejí s odlišnými sadami prediktorů využitých při jejich modelování. Druhá perspektiva je obecnější. Vzhledem k tomu, že sběr výskytových dat probíhal na lokalitách apriorně považovaných za potenciálně vhodné pro výskyt studovaných druhů (viz @chap:terrain_occur), lze plošný nárůst hodnot Shape, pozorovaný zejména při projekcích do HCO a při projekcích do budoucnosti, interpretovat i jako ústup obecně "horských podmínek". V této perspektivě všechna terénní data (presence i absence) reprezentují horské prostředí, jelikož do tohoto prostředí se soustřeďovaly terénní práce, a nárůst hodnot metriky Shape tedy představuje pro HCO a budoucnost perspektivu prostředí, které je environmentálně vzdálenější než prostředí, která jsem během terénu navštěvoval. Tato interpretace se sice neopírá přímo o modely SDM ani odvozené odpovědi druhů na environmentální faktory, je ale v souladu s představou obecného ústupu horských podmínek v budoucnosti @engler2011. Ačkoliv na základě samotných hodnot Shape nelze posoudit schopnost jednotlivých druhů přežívat v environmentálně odlišných podmínkách, může být rostoucí míra environmentální extrapolace nejen zdrojem nejistoty časových projekcí, ale také odrazem potenciálně nepříznivého vývoje podmínek alpinského prostředí na Balkáně.

=== Terénní validace

#v(7pt)

Přes veškeré možnosti statistické validace modelů SDM zůstává významným krokem k posouzení věrohodnosti jejich prostorových predikcí nezávislé terénní ověření. Význam tohoto kroku demonstrovali #cite(<radomski2022poorlyknownspecies>, form: "prose"), kteří při porovnávání predikční schopnosti různých metod modelování rozšíření stenoendemického mloka _Plethodon meridianus_ na základě nezávisle získaných validačních dat zjistili, že značná část modelů nebyla schopna správně predikovat výskyt řady populací, zejména v okrajových částech areálu druhu. Na druhou stranu práce #cite(<mccune_2016_SDM_rare>, form: "prose") ukázala, že i přes určité limitace mohou modely SDM představovat vhodný nástroj pro plánování terénního průzkumu, který v případě této studie vedl k objevení dosud neznámých populací několika vzácných rostlinných druhů v severoamerických lesích.

Vhodným pokračováním této práce by proto bylo využití vytvořených projekcí k naplánování dalších terénních prací. Vedle průzkumu dosud nenavštívených lokalit s vysokou predikovanou vhodností by také mohlo být přínosné zaměřit se na lokality s nízkou predikovanou vhodností a na oblasti s kombinacemi environmentálních podmínek, které jsou v dosavadních výskytových datech nedostatečně zastoupeny. Takto nastavené terénní práce by mohly posloužit k nezávislému posouzení věrohodnosti prostorových predikcí a zároveň k případnému sběru environmentálních dat lépe charakterizujících mikrostanoviště jednotlivých druhů. Nově získaná data by navíc mohla být využita ke zpřesnění výchozích modelů a modelování rozšíření druhů by se tak stalo součástí iterativního procesu poznávání jejich ekologie.

== Ekologická a biogeografická diskuse

#v(7pt)

Ačkoli současné projekce většiny studovaných druhů vykazují podobný ostrůvkovitý charakter rozložení vhodných stanovišť, jejich časové projekce naznačují, že dynamika populací se od posledního glaciálního maxima mohla u jednotlivých druhů vyvíjet odlišně. Zatímco u některých druhů ‒ _G. tergestina_, _P. orbiculare_ & _S. blavii_ ‒ ose podle výsledků modelování během LGM vhodná stanoviště mohla rozšiřovat do nižších poloh a vzájemně propojovat, u zbývajících druhů mohlo docházet spíše k jejich geografickým posunům mezi jednotlivými částmi studované oblasti. Oba mechanismy jsou již popsané v literatuře jako teoretické scénáře glaciální dynamiky areálů horské květeny @birks2008alpines @holderegger2009discussion @flantua_flickering. Výsledky této práce jsou v tomto kontextu zajímavé zejména tím, že na rozdílnou dynamiku potenciálních areálů poukazují u druhů, které dnes obývají podobná stanoviště a jejichž odvozené klimatické nároky vykazují řadu společných rysů.

Představě glaciálního rozšiřování a propojování areálů nejlépe odpovídají výsledky pro _Saxifraga blavii_, u níž jsou současné izolované oblasti vyšší vhodnosti v projekci do LGM nahrazeny rozsáhlým a relativně spojitým pásem vhodných podmínek napříč Dinaridy. Tyto výsledky poskytjí zajímavou paralelu k fylogeografické studii druhu _Campanula orbelica_ @ronikier2023high. Navzdory predikovanému propojení klimaticky vhodných oblastí během LGM vykazovaly populace tohoto druhu v geograficky blízkých pohořích Rila a Pirin výraznou genetickou diferenciaci, což naznačuje, že poplace byly do jisté míry stále izolovány. Jedním z možných vysvětlení je rozdílný charakter geologického podloží obou pohoří, který mohl omezovat migraci druhu i během klimaticky příznivých období. Podobně mohla být i u _S. blavii_ skutečná propojenost populací podmíněna nejen klimatickou vhodností, ale také prostorovým rozložením specifických vápencových a disturbovaných stanovišť. Přestože lze během glaciálu v důsledku ústupu vegetace předpokládat větší zastoupení suťových stanovišť v krajině, jejich rozšíření pravděpodobně zůstávalo do značné míry ostrůvkovité. Z predikované kontinuity vhodných podmínek tak nelze přímo vyvozovat existenci historicky spojitého areálu.

Výsledky pro druh _Gentiana dinarica_ a _Phyteuma pseudorbiculare_ naopak naznačují, že glaciální ochlazování nemuselo u těchto druhů nutně vést k rozšiřování vhodných stanovišť. Navzdory podobné negativní odpovědi na gradient letních teplot jako u _S. blavii_ docházelo u těchto druhů v projekcích do LGM k poklesu vhodnosti v částech jejich současných center rozšíření. Přinejmenším u _P. pseudorbiculare_ by mohl být tento prostorový vzorec vysvětlen vývojem srážkových poměrů, kdy pokles srážek během nejteplejšího čtvrtletí v jihovýchodních Dinaridech mohl působit proti vlivu ochlazení, zatímco v severozápadní části studovaného území se mohly oba klimatické faktory vzájemně doplňovat. Tento prostorově nehomogenní vývoj tak mohl vedle elevačních posunů areálů podmiňovat také rozsáhlejší geografické přesuny mezi jednotlivými částmi Dinarid. Obdobný prostorový vzorec byl popsán u druhu _Gentianella crispata_, u něhož byly na základě kombinace fylogeografických analýz a modelů SDM předpokládány rozsáhlejší oblasti glaciálního přežívání v severní části areálu, zatímco směrem k jihu byly tyto oblasti menší a více fragmentované @reich2022biogeography. Elevační a geografické posuny areálů přitom nemusely být vzájemně výlučné ani v rámci jednoho druhu, což naznačují fylogeografické výsledky pro _Cerastium dinaricum_ @kutnjak2014escaping. Ačkoli jsou výsledky u těchto druhů zajímavé v kontextu představy Balkánského poloostrova jako souboru geograficky oddělených glaciálních refugií @spaniel2022plant, při jejich interpretaci je nutné zohlednit nejen nejistotu spojenou s rekonstrukcemi glaciálního klimatu v geomorfologicky členitých oblastech @rentier_2025, ale také nejistotu ohledně platnosti předpokladu časové stability ekologických vztahů (_niche conservatism_).

Rozdílný průběh změn dostupnosti a propojenosti vhodných stanovišť mohl mít u jednotlivých druhů významné důsledky také pro evoluční vývoj jednotlivých populací. Geografická izolace je považována za jeden z hlavních mechanismů diferenciace evropské horské flóry @smycka2022tempo @boucher_allopatric. Pokud se u některých druhů během glaciálních období skutečně vytvářely rozsáhlejší spojité areály, mohlo docházet k opakovanému obnovování genetického toku mezi populacemi izolovanými během interglaciálů. U jiných druhů mohla naopak geografická izolace přetrvávat i během glaciálních období, případně mohlo docházet ke změnám vzájemného prostorového uspořádání izolovaných populací. Současný ostrůvkovitý charakter rozšíření horských rostlin tedy nemusí nutně odrážet podobnou historii jejich geografické izolace. Z tohoto hlediska by bylo zajímavé porovnat míru genetické diferenciace populací _S. blavii_, u níž výsledky naznačují potenciální glaciální propojení vhodných stanovišť, s druhy, u nichž obdobná prostorová kontinuita v projekcích do LGM patrná nebyla. Výsledky takové studie by mohly osvětlit, zda opravdu docházelo ke zvýšenému genetickému toku, případně zda populace zůstavaly izolované v důsledku modely nepodchycených faktorů.

Oproti variabilním výsledkům projekcí do LGM vykazovaly projekce do holocenního klimatického optima u většiny studovaných druhů podobný trend v podobě výrazného poklesu vhodnosti podmínek napříč celou studijní oblastí. Tento trend tedy otevírá otázku možností přežívání alpinských druhů v obdobích s postupujícím oteplováním. Zajímavou paralelu k těmto výsledkům představuje studie na alpinském endemitu _Saxifraga florulenta_, u něhož byla v průběhu postglaciálu rovněž identifikována období téměř úplné absence modelovaných vhodných podmínek a vysvětlení dlouhodobého přežívání druhu poskytly až modely zohledňující existenci topoklimatických mikrorefugií @patsiou2014topo. Vzhledem k geomorfologické členitosti Dinarid lze existenci obdobných stanovišť předpokládat i ve studovaném území, jejich identifikaci však pravděpodobně neumožňuje prostorové rozlišení použitých klimatických prediktorů. Vysoká míra environmentální extrapolace projekcí do HCO navíc komplikuje posouzení samotné intenzity předpokládaného úbytku vhodných podmínek. Pro identifikaci potenciálních dlouhodobě stabilních refugií by proto bylo vhodné nejen zohlednit topograficky podmíněnou mikroklimatickou heterogenitu @scherrer2011topographically, ale také prozkoumat časovou kontinuitu vhodných podmínek v průběhu celého postglaciálu, jelikož v tomto období mohl již dostatečně zesílit vliv lidské činnosti podporující udržování bezlesých stanovišť @tasser2002impactlanduse.

Projekce do budoucnosti u většiny studovaných druhů naznačují pokračující omezování a fragmentaci oblastí s vysokou vhodností, přičemž zejména v druhé polovině 21. století (predikce pro období 2071–2100) se výrazněji projevují rozdíly mezi jednotlivými klimatickými scénáři SSP. U druhů, jejichž rozšíření vhodných stanovišť je dle projekcí v současnosti limitováno na nejvyšší partie centrálních Dinarid (_G. dinarica_, _P. pseudorbiculare_ & _S. blavii_) tak u scénáře SSP5-8.5 dochází k téměř úplnému vymizení vhodných stanovišť. Tyto výsledky odpovídají dosavadním předpovědím vývoje potenciálních areálů evropských vysokohorských rostlin, u nichž je možnost dalšího elevačního posunu omezena @engler2011. Výrazně odlišný obraz poskytují modely pro druh _Primula kitaibeliana_, u níž bylo v projekcích do HCO i budoucích klimatických podmínek predikováno zvýšení vhodnosti nejvyšších poloh centrálních Dinarid. Tento výsledek odpovídá odvozené preferenci relativně mírnějšího horského klimatu a naznačuje, že v případě tohoto druhu by namísto nedostatku klimaticky vhodných stanovišť mohla být významným faktorem limitujícím jeho budoucí rozšíření geografická izolace současných populací od nově vhodných oblastí. Taková disperzní limitace byla popsána u řady evropských horských rostlin i v kontextu jejich postglaciálního vývoje @dullinger2012postglacmigration. Na druhou stranu v případě _P. kitaibeliana_ nelze v důsledku geografického omezení presenčních záznamů dostatečně oddělit vliv klimatických podmínek od vlivu historických a disperzních omezení rozšíření druhu, jelikož známý areál druhu je limitován na západní pohoří Chorvatska a Bosny a Herzegoviny. Výsledky modelů pro tento druh je tedy zapotřebí brát s rezervou, jelikož jeho rozšíření může být již v současnosti limitováno disperzí a nemusí tak plně reflektovat jeho klimatickou niku. K neúplnému zachycení klimatické niky však může docházet i v důsledku geografického vymezení studijní oblasti, jako je tomu pravděpodobně u druhu _Phyteuma orbiculare_, jejíž skutečný areál daleko přesahuje studované území (_niche truncation_). V tomto případě by proto bylo žádoucí rozšířit soubor výskytových pozorování o data z dalších částí areálu a následně posoudit stabilitu odvozených ekologických vztahů.

Obecně je však významným omezením časových projekcí nemožnost zahrnout některé ekologicky relevantní prediktory, které při modelování na současných podmínkách umožňují přesněji vymezit vhodná stanoviště jednotlivých druhů. Příkladem může být krajinný pokryv, který je možné v současnosti díky metodám dálkového průzkumu Země získávat ve velmi jemném prostorovém rozlišení, avšak pro ostatní časové roviny srovnatelná data neexistují. Význam tohoto prediktoru se projevil u všech studovaných druhů a u většiny modelovaných rozlišení dosahoval vysoké míry příspěvku do finálního ESM. Na druhou stranu ani při relativně jemném prostorovém rozlišení však nemusejí jednotlivé kategorie krajinného pokryvu dostatečně postihovat ekologickou heterogenitu stanovišť. Dobrým příkladem jsou odvozené vztahy druhů _G. tergestina_ a _S. blavii_, u nichž byla zvýšená vhodnost asociována s kategorií travinných porostů. Zatímco _G. tergestina_ je vázána přímo na otevřené travinné porosty, výskyt _S. blavii_ byl ‒ na příklad na náhorní plošině Sinjajevina ‒ omezen na drobné disturbované plošky uvnitř těchto porostů, přičemž rozloha těchto mikrostanovišť je pod rozlišovací schopností použitého krajinného pokryvu a podobné modelové odpovědi obou druhů na tento prediktor tak mohou odrážet značně odlišné ekologické nároky.

Výsledky této práce tedy ukazují, že současné relativně podobné rozšíření studovaných druhů může vycházet z několika odlišných mechanismů, které se vzájemně nevylučují. Vedle rozdílných klimatických nároků může být pro dynamiku rozšíření vhodných stanovišť konkrétních druhů zásadní také míra specializace na konkrétní typy mikrostanovišť, jejichž dostupnost a prostorová propojenost se nemusejí měnit souběžně s klimatickou vhodností. Přestože studované druhy v současnosti často obývají stejné horské masivy, mohly se v průběhu pleistocénních klimatických oscilací výrazně lišit v reakci na tyto změny klimatu a právě v kombinací s preferencí konkrétního mikrostanoviště nejsou modely SDM schopné zachytit všechny potenciálně vhodné lokality. Zajímavým rozšířením k prezentovaným projekcím vhodnosti stanovišť by mohlo být propojení modelované dynamiky vhodnosti s poznatky o populační historii jednotlivých druhů. Tyto poznatky by v kombinaci s historickými projekcemi mohly představovat významný krok k lepšímu porozumění procesům, které formovaly současnou diverzitu západobalkánské horské flóry.


// # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - #
// závěr
#pagebreak()
= Závěr

#v(7pt)

Cílem této práce bylo prostřednictvím modelů SDM charakterizovat vztahy mezi výskytem šesti západobalkánských horských rostlin (_Gentiana dinarica_, _Gentiana tergestina_, _Primula kitaibeliana_, _Phyteuma orbiculare_, _Phyteuma pseudorbiculare_ & _Saxifraga blavii_) a podmínkami prostředí a tyto vztahy následně využít k prostorovým projekcím vhodnosti stanovišť v současných, minulých a hypotetických budoucích podmínkách. Za tímto účelem byl shromážděn rozsáhlý soubor environmentálních prediktorů a výskytových dat, přičemž převážná část observací druhů pocházela z vlastního terénního průzkumu. Prostřednictvím metody ESM se i přes ‒ u některých druhů ‒ omezené množství dostupných výskytových pozorování podařilo sestavit modely zahrnující široké spektrum environmentálních prediktorů, které u většiny studovaných druhů vykazovaly poměrně dobrou diskriminační schopnost. Vyšší výkonnost modelů přitom nebyla nutně spojena s vyšším množstvím výskytových dat ani s jemnějším prostorovým rozlišením. Výsledky porovnání modelů napříč prostorovými rozlišeními tak nepoukázaly na existenci jednoho obecně optimálního prostorového měřítka. Z hlediska ekologie studovaných druhů se jako významné ukázaly především jejich vazby na klimatické proměnné, charakter krajinného pokryvu a u některých druhů také horninový substrát. Oproti očekáváním vykazovala většina studovaných druhů poměrně nevýrazné odpovědi na gradienty topografických prediktorů, a to i při využití jemnějších prostorových rozlišení. Ačkoliv řada odvozených ekologických vztahů byla v souladu s dostupnými literárními a terénními poznatky, některé křivky odpovědí vykazovaly neočekávané průběhy, které poukazují na možné působení dalších ‒ modely nezachycených ‒ ekologických faktorů a otevírají tak další otázky ohledně ekologie jednotlivých druhů Výpovědní hodnota vytvořených modelů je však stále limitována mnoha faktory. Jedná se zejména o reprezentativnost dostupných výskytových dat a jejich kvalitní pokrytí realizované niky druhu, přesnost hodnot environmentálních prediktorů a jejich schopnost postihnout mikrostanovištní heterogenitu horského prostředí. Navazujícím zdrojem nejistoty časových projekcí je předpoklad nikové neměnnosti jednotlivých druhů, nejistota pramenící z konstrukce klimatických modelů a celková míra environmentální extrapolace. Prezentované projekce je proto nutné chápat jako hypotetické scénáře rozšíření vhodných stanovišť, které nám mohou poskytnout argumentační základ pro sestavování hypotéz, nikoliv jako rekonstrukce či předpovědi skutečných areálů jednotlivých druhů.

Projekce odvozených ekologických vztahů na současné podmínky prostředí ukazují u většiny studovaných druhů ostrůvkovité rozšíření vhodných stanovišť soustředěné do vyšších poloh západobalkánských pohoří. Navzdory tomuto podobnému charakteru současného rozšíření však projekce do posledního glaciálního maxima naznačují dva prostorově odlišné scénáře změn vývoje vhodných stanovišť: jejich sestup do nižších poloh a vytvoření potenciálně vhodných oblastí na úpatí masivů (_G. tergestina_ a _S. blavii_) a geografický přesun potenciálně vhodných lokalit mezi jednotlivými částmi studovaného území (_G. dinarica_ a _P. pseudorbiculare_). Projekce do holocenního klimatického optima i do budoucích klimatických podmínek u většiny studovaných druhů naznačují ústup vhodných stanovišť, přičemž výraznou výjimku z tohoto trendu představuje _P. kitaibeliana_, u níž modely naopak predikují nárůst vhodnosti v nejvyšších polohách. Zároveň však projekce do teplejších klimatických podmínek (HCO & budoucí scénáře) vykazují zvýšenou míru environmentální extrapolace, která vedle omezené statistické opory těchto predikcí poukazuje také na potenciálně nepříznivý vývoj podmínek horského prostředí do budoucna. Výsledky této práce tak poukazují na druhově specifickou dynamiku rozšíření vhodných stanovišť západobalkánských horských rostlin v kontextu minulých i očekávaných budoucích klimatických změn. Přínos práce spočívá vedle samotných modelových výstupů také ve shromáždění výskytových a environmentálních dat a ve vytvoření modelovacího postupu využitelného při studiu dalších druhů. Získané výsledky představují ucelený podklad pro plánování navazujícího terénního výzkumu či ochranářské péče, ověřování odvozených ekologických vztahů _in situ_ a propojování modelových výstupů s poznatky z dalších oblastí výzkumu. Práce tak otevírá další možnosti poznávání dosud nedostatečně prozkoumané horské flóry západního Balkánu.

// # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - # - #
// literatura
#pagebreak()
= Literatura
#v(7pt)
#bibliography(
  (
    "lit/literatura.bib",
    "lit/software.bib",
    "lit/predictors.bib",
    "lit/plants.bib",
  ),
  style: "copernicus",
  title: none,
)
