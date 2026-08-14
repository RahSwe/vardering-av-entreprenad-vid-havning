# Värdering av entreprenad vid hävning

**AB 04/ABT 06 kap. 8 § 5 – av Richard Sahlberg**

Detta arkiv innehåller artikeln *Värdering av entreprenad vid hävning (AB 04/ABT
06 kap. 8 § 5)* i källkodsform. Texten är skriven i [Typst](https://typst.app/)
och byggs till en PDF om drygt tjugofem sidor.

Artikeln behandlar det värderingsförfarande som AB 04 och ABT 06 kap. 8 § 5
anvisar när parterna efter en hävning inte kan enas om värdet av utfört arbete.
Regleringen är knapphändig, och framställningen går igenom förfarandet i den
ordning det typiskt sett löper: förordnandet av värderingsnämnd, valet av
ledamöter, procedurens särdrag, förfarandets ramar, värderingen av
kontraktsarbete med den proportionella metoden, ÄTA-arbeten, fel och skador,
värderingsutlåtandet, kostnaderna, rättelse för fel som framträder senare och
frågan om värderingen är bindande.

Artikeln publicerades ursprungligen i **Festskrift till Per Samuelsson**,
Juristförlaget i Lund 2024, s. 539–577. Texten återges här ordagrant, med
samtliga 67 fotnoter. Festskriftens sidhuvuden och sidnummer hör till bokens
form och ingår därför inte.

## Varför en artikel som källkod

En rättsvetenskaplig framställning om ett standardavtal åldras med avtalet.
Praxis tillkommer, doktrin revideras och regelverket självt kan komma att
ändras – arbetet med att revidera AB 04 pågick redan när artikeln skrevs, vilket
kommenteras i dess sista avsnitt. En tryckt artikel kan inte följa med i den
utvecklingen.

Förvaltad som versionshanterad källkod kan den det. Samma sak som gäller för
Publika Kontrakts standardavtal gäller här:

- varje ändring mellan två utgåvor går att se, ned till ordnivå,
- varje utgåva har en tagg och kan återskapas exakt som den såg ut,
- ändringar föreslås öppet, med motivering i klartext,
- texten kan läsas maskinellt av andra system.

**Publika Kontrakt** (publikakontrakt.se) är ett initiativ för att ge ut svenska
standardavtal som versionshanterad källkod under öppen licens. Denna artikel är
den första texten i projektet som inte är ett avtal utan en kommentar till ett.

## Dokumentets uppbyggnad

| Del | Innehåll |
| --- | --- |
| Förord | om utgåvan i Publika Kontrakt – inte en del av den tryckta artikeln |
| Avsnitt 1 | Inledning (2 stycken) |
| Avsnitt 2 | Allmänt om värderingens funktion och kontext (5) |
| Avsnitt 3 | Förordnandet av värderingsnämnd eller värderingsperson (7) |
| Avsnitt 4 | Förutsättningar och överväganden i fråga om val av ledamot i värderingsnämnd (5) |
| Avsnitt 5 | Värderingsförfarandets procedur och särdrag (5) |
| Avsnitt 6 | Värderingsförfarandets ramar och förutsättningar (18) |
| Avsnitt 7 | Värderingen av utfört kontraktsarbete (29) |
| Avsnitt 8 | Värderingen av ÄTA-arbeten (8) |
| Avsnitt 9 | Värderingen av fel i utförda arbeten (10) |
| Avsnitt 10 | Värderingen av skador i utförda arbeten (1) |
| Avsnitt 11 | Utformningen av värderingsutlåtandet (2) |
| Avsnitt 12 | Kostnaderna för värderingsförfarandet (2) |
| Avsnitt 13 | Rättelse av värdering till följd av fel som framträder efter värderingstidpunkten (5) |
| Avsnitt 14 | Är en värdering bindande eller inte? (5) |
| Avsnitt 15 | Avslutande ord (3) |

Sammanlagt 15 avsnitt, 11 underrubriker, 107 stycken och 67 fotnoter.

## Källformatet

Ett avsnitt per fil i `src/kapitel/NN-<slug>.typ`. Filen inleds med
avsnittsrubriken och innehåller därefter avsnittets stycken:

```typ
#import "../lib.typ": fotnot, kapitel, stycke, underrubrik

#let kapitel-09 = [
  #kapitel(9)[Värderingen av fel i utförda arbeten]

  #stycke(1)[
    Vid platsbesöket för dokumentation av i vilken utsträckning arbetena är
    utförda behöver det också göras en bedömning av …
  ]

  #stycke(2)[
    … utan också för värdeavdrag på grund av fel i de utförda arbetena.#fotnot[
      Jämför uttalande därom i Svea hovrätts dom den 14 december 2016 …
    ]
  ]
]
```

Tre regler bär upp formatet:

1. **`#stycke(M)`** – ett stycke i den tryckta förlagan är ett `#stycke`, och
   numren löper 1..M inom avsnittet. Numret visas diskret i vänstermarginalen i
   den byggda PDF:en, så att ett ändringsförslag kan peka ut *avsnitt 9 stycke 5*
   utan att någon behöver enas om en sidnumrering.
2. **`#fotnot[…]`** – fotnoten skrivs inline i stycket, exakt på den plats i
   meningen där notreferensen står i förlagan. Inga nummer skrivs i källan;
   Typst numrerar noterna löpande genom hela dokumentet vid bygget. Källan är
   därmed okänslig för att en not läggs till eller tas bort.
3. **Ingen typografisk markup i texten.** Källfilerna innehåller varken kursiv
   eller fet stil. Citat ur AB 04, motiven och domar som är kursiverade i
   förlagan återges med de citattecken som redan står i texten. Formatet blir
   därmed rundresesäkert: texten kan exporteras till ren text och tillbaka utan
   att något går förlorat.

Underrubriker inom ett avsnitt skrivs med `#underrubrik[…]`. De numreras inte
och bär ingen egen hänvisningsadress; styckenumreringen löper obruten genom hela
avsnittet. Uppställningar skrivs med `#lista(format, …)`, till exempel
`#lista("(i)", …)` för dispositionsuppräkningen i avsnitt 2.

All formgivning ligger samlad i `src/lib.typ`, som definierar `#kapitel`,
`#underrubrik`, `#stycke`, `#fotnot` och `#lista`. Kapitelfilerna innehåller
därför enbart text och struktur.

## Bygga

### Förutsättningar

- [Typst](https://github.com/typst/typst) 0.15 eller senare
- `poppler-utils` (för `pdftotext`, används av `make verify`)
- GNU Make och bash
- Typsnittet **IBM Plex Sans**. Saknas det används Carlito och därefter Liberation Sans, och saknas
  även det använder Typst sitt inbyggda typsnitt. Radbrytning och sidfall blir
  då annorlunda, och bygget är då inte jämförbart med en utgåva byggd med
  IBM Plex Sans.

Installation på Debian/Ubuntu:

```sh
sudo apt install poppler-utils fonts-ibm-plex
# Typst installeras t.ex. med:
cargo install --locked typst-cli
# eller via nedladdad binär från https://github.com/typst/typst/releases
```

På macOS med Homebrew:

```sh
brew install typst poppler
brew install --cask font-ibm-plex-sans
```

### Bygg hela artikeln

```sh
make build
```

Resultatet hamnar i `dist/Vardering-Av-Entreprenad-Vid-Havning-v<version>.pdf`,
där versionen läses ur filen `VERSION` och skickas in till Typst. Samma version
skrivs ut på titelsidan och i sidfoten på varje sida.

### Kontrollera bygget

```sh
make verify
```

`scripts/verify.sh` extraherar texten ur den byggda PDF:en och kontrollerar att

1. titelsidan har titel, författare, ursprungsrad, version och en
   innehållsförteckning med en post per avsnitt,
2. samtliga femton avsnittsrubriker finns, numrerade 1..15 och i rätt ordning,
3. samtliga elva underrubriker finns,
4. styckenumreringen i `src/` är obruten 1..M inom varje avsnitt,
5. fotnoterna är numrerade 1..67 utan luckor och i samma ordning som
   motsvarande `#fotnot` står i källfilerna,
6. varje textblock i `src/` återfinns normaliserat i PDF:en.

Kontroll 5 är den som i praktiken fångar flest fel vid ändringsarbete: en not
kan inte flyttas, läggas till eller tas bort utan att kontrollen visar var i
ordningen det skett.

### Bygg ett enskilt avsnitt

```sh
scripts/build.sh --component kapitel-07
make kapitel-07          # samma sak via Make
make komponenter         # bygger alla komponenter
```

Giltiga komponentnamn: `titelsida`, `forord`, `kapitel-01` … `kapitel-15`.
Resultatet hamnar i `dist/komponenter/`. Fotnotsnumreringen börjar då om från 1,
eftersom komponenten byggs fristående.

### Bygg om löpande under arbete

```sh
make watch
```

## Arkivets uppbyggnad

```
VERSION                     versionsnummer, läses av byggscriptet
CHANGELOG.md                ändringslogg (Keep a Changelog)
LICENSE                     CC BY 4.0 – gäller artikeltexten
LICENSE-CODE                MIT – gäller byggscript och Typst-kod
CONTRIBUTING.md             så föreslår du ändringar
Makefile                    build, verify, clean m.m.
scripts/build.sh            bygger hela artikeln eller en komponent
scripts/verify.sh           strukturkontroll av den byggda PDF:en
src/lib.typ                 formgivning och komponentfunktioner
src/main.typ                monterar hela dokumentet
src/titelsida.typ           titelsida med automatisk innehållsförteckning
src/forord.typ              förord till utgåvan i Publika Kontrakt
src/kapitel/NN-*.typ        ett avsnitt per fil
dist/                       byggd PDF
```

## Versionspolicy

Versionsnumren följer `MAJOR.MINOR.PATCH`:

| Del | Höjs när |
| --- | --- |
| **MAJOR** | En ståndpunkt i framställningen ändras. Hit hör varje ändring som gör att texten säger något annat än förut om rättsläget, metodiken eller tolkningen av en bestämmelse. |
| **MINOR** | Nytt material läggs till utan att befintliga ståndpunkter ändras: nya avsnitt eller stycken, nya fotnoter, hänvisningar till praxis som tillkommit, förtydliganden som bekräftar vad som redan sagts. |
| **PATCH** | Redaktionella rättelser. Stavfel, felaktiga målnummer och sidhänvisningar, formgivningsändringar – allt utan påverkan på innehållet. |

Version 1.0.0 motsvarar den ursprungligen tryckta texten.

## Så hänvisar man till en bestämd version

Ange versionen och den plats i texten som avses:

> Richard Sahlberg, Värdering av entreprenad vid hävning (AB 04/ABT 06 kap. 8
> § 5), version 1.0.0, avsnitt 7 stycke 4.

Avsnittsnumret framgår av rubriken, styckenumret av marginalen och versionen av
titelsidan och sidfoten på varje sida (`Värdering av entreprenad vid hävning v
1.0.0`).

Den angivna versionen återskapas exakt med:

```sh
git clone <arkivets-url> vardering-av-entreprenad-vid-havning
cd vardering-av-entreprenad-vid-havning
git checkout v1.0.0
make build
```

Varje utgiven version har en annoterad git-tagg på formen `vMAJOR.MINOR.PATCH`.
Taggade versioner ändras aldrig i efterhand; rättelser sker genom en ny version.

Bygget är bitidentiskt: samma tagg ger samma PDF varje gång, på varje maskin med
samma Typst-version och samma typsnitt installerat. Dokumentet innehåller därför
inget byggdatum. En läsare kan alltså kontrollera att en mottagen fil verkligen
är den utgåva som anges:

```sh
sha256sum dist/Vardering-Av-Entreprenad-Vid-Havning-v1.0.0.pdf
```

## Bidra

Se `CONTRIBUTING.md`. Ändringsförslag kan också lämnas via publikakontrakt.se.

## Licens

- **Artikeltexten** (`src/titelsida.typ`, `src/forord.typ`, `src/kapitel/`,
  `dist/`) licensieras under
  [Creative Commons Erkännande 4.0 Internationell (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/deed.sv).
  Se `LICENSE`.
- **Byggscript, Makefile och Typst-kod** (`scripts/`, `Makefile`,
  `src/lib.typ`) licensieras under MIT. Se `LICENSE-CODE`.

Vid vidarebruk ska upphovsmannen anges, och versionen bör anges så att lydelsen
går att kontrollera. En ändrad version av texten ska inte spridas på ett sätt
som ger intryck av att vara den ursprungligen publicerade artikeln eller en
utgåva som författaren står bakom.
