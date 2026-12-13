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

//////////////////////////////////////

#heading(level: 1, numbering: none, outlined: false)[Abstract]

#v(7pt)

The present-day distribution of mountain plants reflects not only their ecological requirements but also past changes in the availability of suitable habitats. In the mountains of the western Balkans, however, the ecological and historical factors underlying the distribution of many plant species remain poorly understood. This thesis uses species distribution models (SDMs) to investigate the ecological requirements of six Balkan mountain plant species (_Gentiana dinarica_, _Gentiana tergestina_, _Primula kitaibeliana_, _Phyteuma orbiculare_, _Phyteuma pseudorbiculare_ and _Saxifraga blavii_) and the temporal dynamics of their potentially suitable habitats. Based on presence and absence data obtained primarily through original field surveys specifically designed for SDM purposes, models were developed using the ensemble of small models (ESM) approach at four spatial resolutions (100, 200, 500 and 1000 m).

Despite the methodological challenges associated with modelling species distributions in mountainous environments, the models exhibited relatively good discriminatory ability for most of the studied species, with neither finer spatial resolution nor larger sample sizes consistently resulting in improved model performance. Species occurrences were primarily associated with climatic variables, land cover and geological substrate, whereas relationships with topographic predictors were generally weak, contrary to expectations. Despite similarities in the present-day distribution patterns of suitable habitats, projections to the Last Glacial Maximum suggest contrasting spatial dynamics among the studied species: a shift towards lower elevations for _G. tergestina_ and _S. blavii_, and a geographical shift in areas of high habitat suitability for _G. dinarica_ and _P. pseudorbiculare_. Projections to the Holocene Climatic Optimum and future climatic conditions suggest a contraction of suitable habitats for most species, with the exception of _P. kitaibeliana_, for which the models predict increased habitat suitability at the highest elevations. The identified model limitations include the likely incomplete characterisation of the ecological niches of some species, the insufficient ability of predictors to capture microhabitat heterogeneity, and increased environmental extrapolation when projecting models to warmer climatic conditions. Despite these limitations, this thesis provides a basis for formulating biogeographical hypotheses and for further research into the ecology and population history of the western Balkan mountain flora.

#v(4mm)
*Keywords:* Balkan Peninsula, alpine flora, species distribution modelling (SDM), climate change, spatial resolution
