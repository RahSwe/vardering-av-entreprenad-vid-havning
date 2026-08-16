// lib.typ – formgivning och komponentfunktioner för artikeln
// "Värdering av entreprenad vid hävning (AB 04/ABT 06 kap. 8 § 5)".
//
// Typst-koden i denna fil licensieras under MIT (se LICENSE-CODE).
// Artikeltexten i övriga src-filer är författad av Richard Sahlberg och
// licensieras under CC BY 4.0 (se LICENSE).
//
// Typografin följer Publika Kontrakts övriga arkiv (typsnitt, sidfot och
// ordmärke), men sidformatet och satsytan följer den tryckta förlagan i
// Festskrift till Per Samuelsson, uppmätt ur förlagets korrektur:
//   sidformat          165 × 242 mm
//   satsyta            105 mm bred, speglade marginaler: inre 28 mm,
//                      yttre 32 mm, överkant 24 mm, underkant 29 mm
//   brödtext           IBM Plex Sans 11 pt (Carlito som reserv)
//   avsnittsrubrik     13 pt fet, satt som "N  Rubrik"
//   underrubrik        11 pt fet
//   fotnoter           9 pt, löpande numrering genom hela dokumentet
//   styckenummer       7,5 pt grått i vänstermarginalen
//   radavstånd         0,3184 em (motsvarar Words radhöjd 1,08)
//   styckeavstånd      radavstånd + 8 pt
//
// Ordmärket "PUBLIKA KONTRAKT" sätts i spärrad versal brödtext, inte som
// logotyp. Bygget behöver därför inga externa bild- eller typsnittsfiler.
//
// Detta är en artikel, inte avtalsvillkor. Källformatet har därför ingen
// paragrafapparat och inga definitioner, utan bara avsnitt, stycken och
// fotnoter. Varje stycke bär sitt nummer, så att ett ändringsförslag kan
// hänvisa till "avsnitt N stycke M".

// ---------------------------------------------------------------------------
// Konstanter
// ---------------------------------------------------------------------------

#let brodfont = ("IBM Plex Sans", "Carlito", "Liberation Sans", "DejaVu Sans")

#let brodstorlek = 11pt // brödtext
#let avsnittsstorlek = 13pt // avsnittsrubrik
#let underrubriksstorlek = 11pt // underrubrik
#let fotnotsstorlek = 9pt // fotnotstext
#let radfaktor = 0.3184em // radavstånd

// Styckeavståndet anges som absolut mått. Ett em-baserat mått skulle inuti
// show-regler för rubriker räknas om mot rubrikens grundgrad och ge drift.
#let styckeavstand = 0.3184 * brodstorlek + 8pt // 11,5024 pt

#let sidfotsgra = luma(45%)

// Styckenumret sätts i vänstermarginalen. Numrets högerkant ligger
// `nummer-avstand` till vänster om satsytan.
#let nummer-bredd = 18pt
#let nummer-avstand = 8pt

// Bredden på fotnotsnumrets kolumn i notapparaten.
#let fotnotsnummer-bredd = 12pt

// Indrag i numrerade listor.
#let list-indrag = 0pt
#let list-textindrag = 30pt

// ---------------------------------------------------------------------------
// Ordmärket PUBLIKA KONTRAKT
// ---------------------------------------------------------------------------
//
// Ordmärket är text, inte bild: versaler i brödtextens typsnitt med spärrning.
// Spärrningen läggs av Typst även efter sista tecknet; den dras därför av på
// slutet, så att ordmärket blir optiskt centrerat när det centreras.

#let ordmarke(storlek: 9pt, sparr: 0.22em, fill: black, vikt: "regular") = box(
  text(size: storlek, weight: vikt, tracking: sparr, fill: fill)[PUBLIKA KONTRAKT]
    + text(size: storlek)[#h(-sparr)],
)

// ---------------------------------------------------------------------------
// Sidfot
// ---------------------------------------------------------------------------
//
// Ordmärket vänsterställt, sidnummer på formen "N (40)" centrerat och
// versionsmarkeringen diskret till höger. Totalsidantalet räknas fram av Typst
// och hårdkodas inte. Versionsmarkeringen gör att en utskriven sida alltid kan
// härledas till en bestämd utgåva av texten.

#let sidfot(version) = context {
  let n = counter(page).at(here()).first()
  let total = counter(page).final().first()
  grid(
    columns: (1fr, auto, 1fr),
    align: (left + horizon, center + horizon, right + horizon),
    ordmarke(storlek: 6.5pt, sparr: 0.2em, fill: sidfotsgra),
    text(size: brodstorlek)[#n (#total)],
    // box() håller versionsmarkeringen på en rad på det smala sidformatet.
    box(text(size: 6.5pt, fill: sidfotsgra)[Värdering av entreprenad vid hävning v #version]),
  )
}

// ---------------------------------------------------------------------------
// Dokumentuppsättning
// ---------------------------------------------------------------------------

#let artikel(version: "0.0.0", body) = {
  set document(
    title: "Värdering av entreprenad vid hävning (AB 04/ABT 06 kap. 8 § 5)",
    author: "Richard Sahlberg",
    keywords: (
      "entreprenadrätt",
      "AB 04",
      "ABT 06",
      "hävning",
      "värdering",
      "värderingsnämnd",
      "proportionella metoden",
      "Publika Kontrakt",
    ),
    // Utan datum blir bygget bitidentiskt varje gång. Det gör att en läsare kan
    // kontrollera att en mottagen PDF är exakt den som en viss tagg ger.
    date: none,
  )

  set page(
    width: 165mm,
    height: 242mm,
    margin: (inside: 28mm, outside: 32mm, top: 24mm, bottom: 29mm),
    binding: left,
    footer: sidfot(version),
    footer-descent: 8mm,
  )

  set text(
    font: brodfont,
    size: brodstorlek,
    lang: "sv",
    region: "se",
    hyphenate: false,
    kerning: false,
    top-edge: "ascender",
    bottom-edge: "descender",
  )

  set par(leading: radfaktor, spacing: styckeavstand, justify: false)

  // Fotnoterna numreras löpande genom hela dokumentet, som i den tryckta
  // förlagan där numreringen går från 1 till 67 utan omstart per sida.
  set footnote(numbering: "1")
  set footnote.entry(
    separator: line(length: 30%, stroke: 0.5pt + sidfotsgra),
    clearance: 12pt,
    gap: 0.5 * radfaktor + 4pt,
    indent: 0pt,
  )
  // Fotnotsnumret sätts i egen kolumn, så att flerradiga noter får hängande
  // indrag och notnumren står i linje med varandra.
  show footnote.entry: it => {
    let nr = counter(footnote).at(it.note.location()).first()
    set text(size: fotnotsstorlek)
    set par(leading: radfaktor, spacing: 6pt, justify: false)
    grid(
      columns: (fotnotsnummer-bredd, 1fr),
      column-gutter: 4pt,
      align: (right + top, left + top),
      text(fill: sidfotsgra)[#nr],
      it.note.body,
    )
  }

  // Avsnittsrubrik: 13 pt fet med luft över. Inga sidbrytningar tvingas fram –
  // detta är en löpande framställning, inte en avtalstext med kapitel.
  show heading.where(level: 1): it => block(
    above: 26pt,
    below: styckeavstand,
    sticky: true,
    text(size: avsnittsstorlek, weight: "bold", it.body),
  )

  // Underrubrik: 11 pt fet.
  show heading.where(level: 2): it => block(
    above: 18pt,
    below: styckeavstand,
    sticky: true,
    text(size: underrubriksstorlek, weight: "bold", it.body),
  )

  body
}

// ---------------------------------------------------------------------------
// Komponentfunktioner
// ---------------------------------------------------------------------------

// Avsnittsrubrik. Numret sätts före rubriken och följer med till
// innehållsförteckningen, så att en hänvisning till "avsnitt 7" går att slå
// upp direkt.
#let kapitel(nr, titel) = heading(level: 1)[#nr#h(11pt)#titel]

// Underrubrik inom ett avsnitt. Underrubriker numreras inte och tas inte med i
// innehållsförteckningen; de delar in ett avsnitt men bär ingen egen
// hänvisningsadress. Styckenumreringen löper obruten genom hela avsnittet.
#let underrubrik(titel) = heading(level: 2, outlined: false, bookmarked: true)[#titel]

// Brödtextstycke med sitt nummer diskret satt i vänstermarginalen. Numret gör
// att ett ändringsförslag kan hänvisa till "avsnitt N stycke M" utan att
// parterna behöver enas om en sidnumrering.
#let stycke(nr, body) = block(above: styckeavstand, below: 0pt, width: 100%, {
  place(
    top + left,
    dx: -(nummer-bredd + nummer-avstand),
    dy: 0.2em,
    box(width: nummer-bredd, align(right, text(
      size: 7.5pt,
      fill: sidfotsgra,
      weight: "regular",
    )[#nr])),
  )
  body
})

// Fotnot. Tunn omslagning av Typsts `footnote`, så att källfilerna inte
// behöver känna till Typsts egna namn och så att formgivningen kan ändras på
// ett ställe. Fotnoten skrivs inline på den plats i meningen där noten hör
// hemma; numret sätts av Typst vid bygget.
#let fotnot(body) = footnote(body)

// Numrerad lista. `format` anges enligt Typst `numbering`, dvs "1.", "1)" eller
// "(i)". Grid används i stället för `enum` för att textkolumnen ska ligga på
// fast indrag oavsett numrets bredd.
#let lista(format, ..poster, indrag: list-indrag, textindrag: list-textindrag) = block(
  above: styckeavstand,
  below: styckeavstand,
  grid(
    columns: (indrag, textindrag, 1fr),
    row-gutter: radfaktor,
    ..poster
      .pos()
      .enumerate()
      .map(((i, post)) => ([], numbering(format, i + 1), post))
      .flatten()
  ),
)
