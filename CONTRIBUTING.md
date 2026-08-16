# Bidra till Värdering av entreprenad vid hävning

Tack för att du vill bidra. Artikeln förvaltas som öppen källkod inom **Publika
Kontrakt** (publikakontrakt.se). Det innebär att ändringar av texten föreslås
öppet, motiveras i klartext och kan granskas ord för ord innan de blir en del av
en ny utgiven version.

Läs `README.md` först, särskilt avsnitten om källformatet och versionspolicyn.

## Grundregler

1. **Publicerade versioner ändras aldrig.** En taggad version (`v1.0.0`,
   `v1.1.0`, …) är den lydelse som någon kan ha hänvisat till i ett
   värderingsutlåtande, en inlaga eller en annan text. Rättelser sker genom en
   ny version, aldrig genom att ändra en tagg.
2. **Ett avsnitt per pull request.** Det gör granskningen hanterbar och gör det
   möjligt att ta in en ändring och avvakta med en annan.
3. **Juridisk motivering krävs.** Ett förslag som bara säger att en formulering
   blir bättre kan inte bedömas. Se mallen nedan.
4. **Ändra inte formgivningen i samma PR som texten.** Ändringar i `src/lib.typ`
   hör till separata pull requests.
5. **Bygget ska gå igenom.** `make verify` ska köras utan fel innan du öppnar en
   pull request. Ändrar du antalet avsnitt, underrubriker eller fotnoter behöver
   de förväntade värdena i `scripts/verify.sh` ändras i samma pull request, och
   ändringen ska då nämnas i beskrivningen.

## Vad ett bidrag kan vara

Artikeln är en kommentar till ett regelverk som lever. De ändringar som är mest
värdefulla är därför sådana som håller texten à jour:

- **Ny rättspraxis.** Ett avgörande som tillkommit sedan artikeln skrevs och som
  bekräftar, nyanserar eller motsäger en ståndpunkt i texten. Ange målnummer,
  domstol och datum, och peka ut vilket stycke som berörs.
- **Reviderad doktrin.** En ny upplaga av ett verk som artikeln hänvisar till,
  där uttalandet ändrats eller sidan flyttats.
- **Ändrade standardavtalsvillkor.** Arbetet med att revidera AB 04 pågick när
  artikeln skrevs, vilket kommenteras i avsnitt 15. Ändras värderingsreglerna
  behöver texten följa med.
- **Sakfel och redaktionella fel.** Felaktiga målnummer, sidhänvisningar eller
  paragrafhänvisningar. Notera att texten i version 1.0.0 avsiktligt återger den
  tryckta förlagan ordagrant, inklusive sådant som ser ut som skrivfel i
  originalet. En rättelse av ett sådant är ett bidrag, men ska då anges som just
  en rättelse i förhållande till den tryckta lydelsen.

Rena omformuleringar utan sakskäl tas normalt inte in. Texten är ett publicerat
verk med en namngiven författare, och lydelsen är inte förhandlingsbar på samma
sätt som ett avtalsvillkor.

## Arbetsgång

```sh
git clone <arkivets-url> vardering-av-entreprenad-vid-havning
cd vardering-av-entreprenad-vid-havning
git checkout -b andring/avsnitt-7-stycke-4-proportionella-metoden
# redigera den berörda avsnittsfilen i src/kapitel/
make verify
```

### Var texten finns

| Del av dokumentet | Fil |
| --- | --- |
| Förord | `src/forord.typ` |
| Avsnitt 1–15 | `src/kapitel/NN-*.typ` |
| Formgivning och komponenter | `src/lib.typ` |

Ett stycke skrivs som:

```typ
#stycke(5)[
  Det nu sagda innebär att den proportionella metoden ska tillämpas inte bara
  för kontraktsarbetena, vilket följer av ordalydelsen i AB 04 kap. 8 § 5, utan
  också för värdeavdrag på grund av fel i de utförda arbetena.#fotnot[
    Jämför uttalande därom i Svea hovrätts dom den 14 december 2016 …
  ]
]
```

- Styckenumren löper 1..M inom avsnittet. Lägger du till ett stycke mitt i ett
  avsnitt behöver de följande numren ändras, och det får då konsekvenser för
  varje hänvisning till en tidigare version. Överväg i stället att utveckla ett
  befintligt stycke, eller lägg det nya stycket sist i avsnittet om innehållet
  medger det.
- Fotnoter skrivs inline med `#fotnot[…]`, exakt på den plats i meningen där
  noten hör hemma. Skriv aldrig ut något notnummer – Typst numrerar noterna
  löpande genom hela dokumentet vid bygget.
- Underrubriker skrivs med `#underrubrik[…]` och numreras inte.
- Använd ingen kursiv eller fet stil. Citat återges med de citattecken som redan
  står i texten.
- Skriv radbrytningar fritt; Typst behandlar enkla radbrytningar som mellanslag.
  En tom rad börjar ett nytt stycke inuti ett `#stycke`, vilket normalt inte ska
  förekomma – ett stycke i förlagan är ett `#stycke`.

### Beskriv ändringen i pull requesten

Använd följande rubriker:

```markdown
## Berörd text
Avsnitt 7 stycke 4, respektive fotnot 21.

## Föreslagen lydelse
<den nya texten, ordagrant>

## Juridisk motivering
Vad ändringen innebär: vilken ståndpunkt som tillkommer, ändras eller
nyanseras, och på vilken grund. Ange rättskällorna med fullständig hänvisning
(målnummer, domstol, datum, sida eller punkt; verk, upplaga och sida). Redovisa
uttryckligen om ändringen står i strid med något som sägs i ett annat avsnitt,
och i så fall hur de förhåller sig till varandra.

## Förhållande till den tryckta lydelsen
Om ändringen avviker från artikelns ursprungliga lydelse i Festskrift till
Per Samuelsson (2024), ange på vilket sätt och varför avvikelsen är motiverad.

## Förslag till versionsklassning
MAJOR, MINOR eller PATCH enligt versionspolicyn i README.md, med kort skäl.
```

## Föreslå ändringar med en AI-agent

Ett ändringsförslag går utmärkt att arbeta fram med hjälp av en AI-agent, så
länge du själv står för bedömningen och granskar resultatet.

**1. Klona arkivet lokalt** och starta agenten i arkivets rot.

**2. Låt agenten läsa in sammanhanget innan den föreslår något.** Be den läsa
`README.md`, `CONTRIBUTING.md` och den berörda avsnittsfilen – inte hela
artikeln. Exempel på en första instruktion:

> Läs README.md, CONTRIBUTING.md och
> src/kapitel/07-vardering-av-utfort-kontraktsarbete.typ. Sammanfatta vad
> avsnitt 7 säger om den proportionella metoden och vilka andra avsnitt som
> bygger vidare på den. Föreslå ingen ändring ännu.

**3. Formulera uppgiften som en avgränsad ändring.** Ett avsnitt per pull
request. Exempel:

> Lägg till en fotnot i avsnitt 9 stycke 5 med hänvisning till <avgörande>, som
> bekräftar att den proportionella metoden ska tillämpas också för värdeavdrag
> på grund av fel. Ändra inte brödtexten.

**4. Kräv motivering.** Be agenten skriva pull request-beskrivningen enligt
mallen ovan, med fullständiga rättskällehänvisningar och förslag till
versionsklassning.

**5. Låt agenten bygga och kontrollera.**

```sh
make verify
scripts/build.sh --component kapitel-09
```

**6. Granska själv innan du skickar in.** Kontrollera diffen ord för ord med
`git diff`. En agent kan formulera om text som du inte bett den ändra; sådant
ska tas bort ur ändringen. Kontrollera särskilt att varje rättskällehänvisning
verkligen finns och säger det som påstås – en påhittad hänvisning är det enskilt
allvarligaste fel ett bidrag till en juridisk text kan innehålla.

Att förslaget arbetats fram med en AI-agent behöver inte döljas – nämn det gärna
i pull requesten. Ansvaret för innehållet ligger dock alltid hos den som skickar
in förslaget.

### Vad du inte ska be en agent göra

- Ändra `VERSION` eller `CHANGELOG.md`. Det gör projektägaren vid utgivning.
- Ändra publicerade taggar eller skriva om historiken.
- Skriva om artikelns ståndpunkter utan att rättskällorna ändrats.
- Ändra flera avsnitt i samma pull request.
- Numrera om stycken i ett avsnitt utan att det uttryckligen efterfrågats.

## Granskning och utgivning

Projektägaren (Richard Sahlberg, författare till artikeln) granskar
ändringsförslagen. Vid utgivning av en ny version:

1. förslag tas in i huvudgrenen,
2. `VERSION` höjs enligt versionspolicyn,
3. `CHANGELOG.md` uppdateras med vad som ändrats och varför,
4. versionen förses med en annoterad tagg `vMAJOR.MINOR.PATCH`,
5. den byggda PDF:en läggs i `dist/`.

## Upphovsrätt och licens

Genom att skicka in ett bidrag medger du att det får ges ut under arkivets
licenser: CC BY 4.0 för artikeltexten och MIT för byggkoden. Du intygar också
att bidraget är ditt eget arbete och inte återger text ur ett verk som någon
annan har rätt till.
