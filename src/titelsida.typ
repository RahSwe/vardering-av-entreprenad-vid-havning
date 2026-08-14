// Titelsida (sida 1): ordmärke, artikelns fullständiga titel, författare,
// licensuppgift, versionsangivelse, ursprungsrad och automatisk
// innehållsförteckning med punktlinjer och sidnummer.

#import "lib.typ": sidfotsgra

#let titelsida(version: "0.0.0") = [
  #v(4.92pt, weak: false)

  #align(center)[
    #block(above: 0pt, below: 15.39pt, box(
      text(size: 26pt, tracking: 0.12em)[PUBLIKA KONTRAKT] + text(size: 26pt)[#h(-0.12em)],
    ))
    #block(above: 0pt, below: 12.4pt, text(size: 20pt, weight: "bold")[
      Värdering av entreprenad vid hävning \
      (AB 04/ABT 06 kap. 8 § 5)
    ])
    #block(above: 0pt, below: 30.21pt, text(size: 13pt)[Richard Sahlberg])
    #block(above: 0pt, below: 28.67pt, text(size: 12pt)[
      Artikeln publicerades ursprungligen i Festskrift till Per Samuelsson, \
      Juristförlaget i Lund 2024, s. 539–577.
    ])
    #block(above: 0pt, below: 0pt, text(size: 12pt)[
      Artikeln förvaltas inom projektet Publika Kontrakt och tillhandahålls \
      under licensen #link("https://creativecommons.org/licenses/by/4.0/deed.sv")[CC BY 4.0].
    ])
    #block(above: 6pt, below: 0pt, text(size: 9.5pt, fill: sidfotsgra)[Version #version])
  ]

  #v(72pt, weak: false)

  // Innehållsförteckningen genereras automatiskt ur avsnittsrubrikerna.
  // Fyllnadstecknet är punkt och sidnumren är högerställda mot
  // högermarginalen.
  #set outline.entry(fill: repeat(gap: 3.2pt, justify: false)[.])
  #show outline.entry: it => block(
    above: 0pt,
    below: 0.3184 * 11pt + 3.4pt, // radavstånd för 11 pt-poster
    text(size: 11pt, link(
      it.element.location(),
      it.body() + box(width: 1fr, it.fill) + h(4.1pt) + it.page(),
    )),
  )

  // Rubriken sätts som vanligt block, inte som `outline`-titel, för att inte
  // fångas av dokumentets show-regel för avsnittsrubriker.
  #block(above: 0pt, below: 12.19pt, text(size: 16pt)[Innehållsförteckning])

  #outline(title: none, depth: 1, indent: 0pt)

  #pagebreak(weak: true)
]
