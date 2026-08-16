#!/usr/bin/env bash
#
# verify.sh – strukturkontroll av den byggda PDF:en.
#
#   scripts/verify.sh [pdf]
#
# Utan argument kontrolleras
# dist/Vardering-Av-Entreprenad-Vid-Havning-v$(cat VERSION).pdf.
#
# Kontrollerna är:
#   1. Titelsida med titel, författare, ursprungsrad, version och
#      innehållsförteckning med en post per avsnitt.
#   2. Samtliga femton avsnittsrubriker finns, numrerade 1..15 i rätt ordning.
#   3. Samtliga elva underrubriker finns.
#   4. Styckenumreringen i src/ är obruten 1..M inom varje avsnitt.
#   5. Fotnoterna är numrerade 1..67 utan luckor och i samma ordning som
#      motsvarande #fotnot i källfilerna.
#   6. All brödtext i src/ återfinns normaliserad i PDF:en.
#
# Ordantal och SHA-256 över den normaliserade brödtexten skrivs ut som
# upplysning, så att en utgåva kan jämföras mellan två byggen.
#
# Licens: MIT (se LICENSE-CODE).

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

VERSION="$(tr -d ' \t\n\r' < VERSION)"
PDF="${1:-dist/Vardering-Av-Entreprenad-Vid-Havning-v${VERSION}.pdf}"

[[ -f "$PDF" ]] || { echo "fel: hittar inte $PDF – kör 'make build' först." >&2; exit 1; }
command -v pdftotext >/dev/null 2>&1 || {
  echo "fel: pdftotext (poppler-utils) hittades inte i PATH." >&2; exit 1; }

mkdir -p "$ROOT/.build"
pdftotext -layout "$PDF" "$ROOT/.build/verify.txt"
pdftotext -raw "$PDF" "$ROOT/.build/verify-raw.txt"

PDF="$PDF" PK_VERSION="$VERSION" python3 - \
  "$ROOT/.build/verify.txt" "$ROOT/.build/verify-raw.txt" <<'PY'
import os, re, sys, unicodedata, pathlib, hashlib

layout = pathlib.Path(sys.argv[1]).read_text(encoding="utf-8")
raw = pathlib.Path(sys.argv[2]).read_text(encoding="utf-8")

fel = []


def kontroll(ok, meddelande):
    if not ok:
        fel.append(meddelande)


# --- normalisering -------------------------------------------------------
# Sidfotsraden räknas inte som brödtext. Sidbrytningstecken blir radbrytning,
# annars klistras sidfoten ihop med nästa sidas första rad.
sidfot = re.compile(
    r"\s*PUBLIKA KONTRAKT\s+\d+ \(\d+\)\s*Värdering av entreprenad vid hävning v \S+\s*"
)
rader = [r.strip() for r in layout.replace("\f", "\n").splitlines() if not sidfot.fullmatch(r)]
pdftext = "\n".join(rader)


def norm(s):
    s = unicodedata.normalize("NFC", s)
    s = s.replace("’", "'").replace("­", "")
    return re.sub(r"\s+", " ", s).strip()


flat = norm(pdftext)
flat_raw = norm(raw.replace("\f", "\n"))

# --- 1. titelsida --------------------------------------------------------
for fras in [
    "PUBLIKA KONTRAKT",
    "Värdering av entreprenad vid hävning",
    "(AB 04/ABT 06 kap. 8 § 5)",
    "Richard Sahlberg",
    "Artikeln publicerades ursprungligen i Festskrift till Per Samuelsson",
    "Juristförlaget i Lund 2024, s. 539–577.",
    "CC BY 4.0",
    "Innehållsförteckning",
    "Version %s" % os.environ.get("PK_VERSION", "").strip(),
]:
    kontroll(norm(fras) in flat, "saknad uppgift på titelsidan: %s" % fras)

# --- 2. avsnittsrubriker -------------------------------------------------
avsnitt = [
    "Inledning",
    "Allmänt om värderingens funktion och kontext",
    "Förordnandet av värderingsnämnd eller värderingsperson",
    "Förutsättningar och överväganden i fråga om val av ledamot i värderingsnämnd",
    "Värderingsförfarandets procedur och särdrag",
    "Värderingsförfarandets ramar och förutsättningar",
    "Värderingen av utfört kontraktsarbete",
    "Värderingen av ÄTA-arbeten",
    "Värderingen av fel i utförda arbeten",
    "Värderingen av skador i utförda arbeten",
    "Utformningen av värderingsutlåtandet",
    "Kostnaderna för värderingsförfarandet",
    "Rättelse av värdering till följd av fel som framträder efter värderingstidpunkten",
    "Är en värdering bindande eller inte?",
    "Avslutande ord",
]

def losa(text):
    """Mönster som tål att pdftotext lagt in extra blanksteg eller radbrytning
    mellan orden, till exempel i en rubrik som radbryts."""
    return r"\s+".join(re.escape(o) for o in text.split())


# Innehållsförteckningen ska ha en post med punktlinje och sidnummer för varje
# avsnitt samt för förordet.
for post in ["Förord till utgåvan i Publika Kontrakt"] + [
    "%d %s" % (i + 1, t) for i, t in enumerate(avsnitt)
]:
    kontroll(
        re.search(r"^%s\.[. ]*\d+\s*$" % losa(post), pdftext, flags=re.M) is not None,
        "innehållsförteckningen saknar post med sidnummer: %s" % post,
    )

positioner = []
for i, t in enumerate(avsnitt):
    rubrik = r"^%s\s*$" % losa("%d %s" % (i + 1, t))
    m = re.search(rubrik, pdftext, flags=re.M)
    kontroll(m is not None, "saknad avsnittsrubrik: %d %s" % (i + 1, t))
    positioner.append(m.start() if m else -1)

kontroll(
    positioner == sorted(positioner) and -1 not in positioner,
    "avsnittsrubrikerna står inte i stigande ordning i dokumentet",
)

# --- 3. underrubriker ----------------------------------------------------
underrubriker = [
    "Allmänt om värderingsförfarandets avgränsning utifrån systematiken i AB 04 kap. 8",
    "Beaktande av hävningsrätt och hävningsgrunder inom ramen för värderingsförfarandet",
    "Beaktandet av ”beskaffenheten” av utförda arbeten",
    "Beaktande av gränsdragningsproblem till följd av hävningen",
    "Beaktande av behov av att göra om arbetsmoment på grund av entreprenörsbyte",
    "Utgångspunkter för värderingen av kontraktsarbete",
    "Metodik för att värdera kontraktsarbete med den proportionella metoden",
    "Beaktande av partsöverenskommelser om värdet av delar av det utförda arbetet",
    "Beaktande av kontraktsarbete med avetablering och återställning",
    "Specialregeln om värdering av material och varor utifrån anskaffningskostnad",
    "Frågan om beaktande av betalningar och betalningsplaner i värderingsförfarandet",
]
for t in underrubriker:
    kontroll(norm(t) in flat, "saknad underrubrik: %s" % t)

# --- 4. styckenumreringen i källfilerna ----------------------------------
kapitelfiler = sorted(str(q) for q in pathlib.Path("src/kapitel").glob("*.typ"))
kontroll(len(kapitelfiler) == 15, "%d kapitelfiler, förväntat 15" % len(kapitelfiler))

stycken = {}
fotnotstext = []
for f in kapitelfiler:
    kalla = pathlib.Path(f).read_text(encoding="utf-8")
    nr = int(re.match(r"(\d+)-", pathlib.Path(f).name).group(1))
    nummer = [int(m.group(1)) for m in re.finditer(r"^  #stycke\((\d+)\)\[", kalla, re.M)]
    stycken[nr] = nummer
    kontroll(
        nummer == list(range(1, len(nummer) + 1)),
        "avsnitt %d: styckenumren är inte obrutna 1..%d; fann %r" % (nr, len(nummer), nummer),
    )
    for m in re.finditer(r"#fotnot\[\n(.*?)\n\s*\]", kalla, re.S):
        fotnotstext.append(re.sub(r"\s+", " ", m.group(1)).strip())

# --- 5. fotnoterna -------------------------------------------------------
kontroll(len(fotnotstext) == 67, "%d fotnoter i src/, förväntat 67" % len(fotnotstext))

for i, text in enumerate(fotnotstext, start=1):
    borjan = norm(re.sub(r"\\([\\#\[\]*_@<>$`~])", r"\1", text))[:45]
    kontroll(
        re.search(r"(?:^|\s)%d\s+%s" % (i, re.escape(borjan)), flat_raw) is not None,
        "fotnot %d har inte numret %d i PDF:en (söker: %s…)" % (i, i, borjan[:40]),
    )

# --- 6. all brödtext i src/ återfinns i PDF:en ---------------------------
def bara_text(s):
    s = unicodedata.normalize("NFC", s).lower()
    s = re.sub(r"[^0-9a-zåäöéüæø]+", " ", s)
    return re.sub(r"\s+", " ", s).strip()


pdf_innehall = re.sub(
    r"p u b l i k a k o n t r a k t \d+ \d+ värdering av entreprenad vid hävning v \d+ \d+ \d+",
    " ",
    bara_text(raw.replace("\f", "\n")),
)
pdf_innehall = re.sub(r"\s+", " ", pdf_innehall)
pdf_ren = bara_text(pdftext)


def ta_bort(strom, bit, pos):
    """Plockar bort `bit` ur `strom` från och med `pos`. En not som Typst
    delat över en sidbrytning ligger i två stycken i läsordningen; funktionen
    tar därför bort längsta möjliga prefix i taget."""
    ord_ = bit.split(" ")
    while ord_:
        lo, hi, basta = 1, len(ord_), 0
        while lo <= hi:
            mitt = (lo + hi) // 2
            if strom.find(" ".join(ord_[:mitt]), pos) >= 0:
                basta, lo = mitt, mitt + 1
            else:
                hi = mitt - 1
        if basta == 0:
            return strom, pos, False
        del_ = " ".join(ord_[:basta])
        i = strom.find(del_, pos)
        strom = strom[:i] + " " + strom[i + len(del_):]
        pos = i
        ord_ = ord_[basta:]
    return strom, pos, True


# Notapparaten bryter läsordningen mitt i ett stycke som löper över en
# sidbrytning. En andra ström där noternas text plockats bort gör att också
# långa stycken kan sökas i ett stycke.
pdf_brodtext = pdf_innehall
pos = 0
noter_i_pdf = set()
for nr, text in enumerate(fotnotstext, start=1):
    ren = bara_text(re.sub(r"\\([\\#\[\]*_@<>$`~])", r"\1", text))
    pdf_brodtext, pos, ok = ta_bort(pdf_brodtext, "%d %s" % (nr, ren), pos)
    kontroll(ok, "fotnot %d återfinns inte i notapparaten" % nr)
    if ok:
        # En lång not kan Typst dela över en sidbrytning. Den räknas som
        # återfunnen även då, och behöver därför inte sökas som ett block.
        noter_i_pdf.add(ren)
pdf_brodtext = re.sub(r"\s+", " ", pdf_brodtext)


def rensa_typst(s):
    s = re.sub(r"^\s*//.*$", "", s, flags=re.M)
    s = re.sub(r"^\s*#(import|let)\b.*$", "", s, flags=re.M)
    s = re.sub(r"#[a-zåäö][\w-]*\s*\((?:[^()\[\]]|\([^()]*\))*\)", " ", s)
    s = re.sub(r"#[a-zåäö][\w-]*", " ", s)
    s = re.sub(r'^\s*"[^"]*"\s*,?\s*$', "", s, flags=re.M)
    s = re.sub(r"^\s*[\[\](),]+\s*$", "", s, flags=re.M)
    s = re.sub(r"\\([\\#\[\]*_@<>$`~])", r"\1", s)
    return s.replace("[", "\n\n").replace("]", "\n\n")


src_filer = ["src/forord.typ"] + kapitelfiler

saknade = []
antal_block = 0
for f in src_filer:
    for block in re.split(r"\n\s*\n", rensa_typst(pathlib.Path(f).read_text(encoding="utf-8"))):
        b = bara_text(block)
        if len(b.split()) < 6:
            continue
        antal_block += 1
        if (b not in pdf_innehall and b not in pdf_ren
                and b not in pdf_brodtext and b not in noter_i_pdf):
            saknade.append((f, b))

for f, b in saknade[:5]:
    fel.append("textblock ur %s återfinns inte i PDF:en: %s..." % (f, b[:90]))
if len(saknade) > 5:
    fel.append("ytterligare %d textblock saknas i PDF:en" % (len(saknade) - 5))

# --- resultat ------------------------------------------------------------
ordantal = len(pdf_ren.split())
summa = hashlib.sha256(pdf_ren.encode("utf-8")).hexdigest()

print("verifierar %s" % os.environ.get("PDF", "PDF"))
print("  avsnittsrubriker   %d" % len(avsnitt))
print("  underrubriker      %d" % len(underrubriker))
print("  stycken            %d (%s)"
      % (sum(len(v) for v in stycken.values()),
         " ".join("a%d:%d" % (k, len(stycken[k])) for k in sorted(stycken))))
print("  fotnoter           %d" % len(fotnotstext))
print("  textblock ur src   %d kontrollerade, %d avvikande" % (antal_block, len(saknade)))
print("  ordantal brödtext  %d" % ordantal)
print("  sha256 brödtext    %s" % summa)

if fel:
    print()
    for f in fel:
        print("FEL: %s" % f)
    print("\n%d fel." % len(fel))
    sys.exit(1)

print("\nAlla kontroller godkända.")
PY
