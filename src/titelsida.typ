// Titelsida (sida 1): ordmärke, artikelns fullständiga titel, författare,
// licensuppgift, versionsangivelse, ursprungsrad och automatisk
// innehållsförteckning med punktlinjer och sidnummer.

#import "lib.typ": sidfotsgra

#let titelsida(version: "0.0.0") = [
  #v(4.92pt, weak: false)

  #align(center)[
    #block(above: 0pt, below: 13pt, box(
      text(size: 19pt, tracking: 0.12em)[PUBLIKA KONTRAKT] + text(size: 19pt)[#h(-0.12em)],
    ))
    #block(above: 0pt, below: 10.5pt, text(size: 15pt, weight: "bold")[
      Värdering av entreprenad vid hävning \
      (AB 04/ABT 06 kap. 8 § 5)
    ])
    #block(above: 0pt, below: 18pt, text(size: 12pt)[Richard Sahlberg])
    #block(above: 0pt, below: 16pt, text(size: 10.5pt)[
      Artikeln publicerades ursprungligen i Festskrift till Per Samuelsson,
      Juristförlaget i Lund 2024, s. 539–577.
    ])
    #block(above: 0pt, below: 0pt, text(size: 10.5pt)[
      Artikeln förvaltas inom projektet Publika Kontrakt och tillhandahålls
      under licensen #link("https://creativecommons.org/licenses/by/4.0/deed.sv")[CC BY 4.0].
    ])
    #block(above: 6pt, below: 0pt, text(size: 9pt, fill: sidfotsgra)[Version #version])
  ]

  #v(18pt, weak: false)

  // Innehållsförteckningen genereras automatiskt ur avsnittsrubrikerna.
  // Fyllnadstecknet är punkt och sidnumren är högerställda mot
  // högermarginalen.
  #set outline.entry(fill: repeat(gap: 3.2pt, justify: false)[.])
  // Sidnumret sätts i egen kolumn i linje med postens sista rad, så att det
  // aldrig kan hamna ensamt på en egen rad när posttexten fyller hela måttet.
  #show outline.entry: it => block(
    above: 0pt,
    below: 0.3184 * 10.5pt + 2.6pt, // radavstånd för 10,5 pt-poster
    text(size: 10.5pt, link(
      it.element.location(),
      grid(
        columns: (1fr, auto),
        column-gutter: 4.1pt,
        align: (left + bottom, right + bottom),
        it.body() + box(width: 1fr, it.fill),
        it.page(),
      ),
    )),
  )

  // Rubriken sätts som vanligt block, inte som `outline`-titel, för att inte
  // fångas av dokumentets show-regel för avsnittsrubriker.
  #block(above: 0pt, below: 10pt, text(size: 14pt)[Innehållsförteckning])

  #outline(title: none, depth: 1, indent: 0pt)

  #pagebreak(weak: true)
]
