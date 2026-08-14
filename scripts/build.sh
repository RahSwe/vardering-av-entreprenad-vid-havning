#!/usr/bin/env bash
#
# build.sh – bygger artikeln till PDF.
#
#   scripts/build.sh                          bygger dist/Vardering-Av-Entreprenad-Vid-Havning-v$(cat VERSION).pdf
#   scripts/build.sh --component kapitel-07   bygger ett enskilt avsnitt
#                                             fristående till dist/komponenter/
#   scripts/build.sh --output annat.pdf       bygger till angiven fil
#
# Giltiga komponentnamn: titelsida, forord, kapitel-01 … kapitel-15.
#
# Licens: MIT (se LICENSE-CODE).

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

VERSION="$(tr -d ' \t\n\r' < VERSION)"
COMPONENT=""
OUTPUT=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --component)
      COMPONENT="${2:-}"
      [[ -n "$COMPONENT" ]] || { echo "fel: --component kräver ett namn" >&2; exit 2; }
      shift 2
      ;;
    --component=*)
      COMPONENT="${1#*=}"
      shift
      ;;
    --output|-o)
      OUTPUT="${2:-}"
      [[ -n "$OUTPUT" ]] || { echo "fel: --output kräver en filväg" >&2; exit 2; }
      shift 2
      ;;
    --output=*)
      OUTPUT="${1#*=}"
      shift
      ;;
    -h|--help)
      sed -n '2,13p' "${BASH_SOURCE[0]}" | sed 's|^# \?||'
      exit 0
      ;;
    *)
      echo "fel: okänd flagga '$1'" >&2
      exit 2
      ;;
  esac
done

command -v typst >/dev/null 2>&1 || {
  echo "fel: typst hittades inte i PATH. Se README.md för installation." >&2
  exit 1
}

# --------------------------------------------------------------------------
# Hela dokumentet
# --------------------------------------------------------------------------
if [[ -z "$COMPONENT" ]]; then
  OUTPUT="${OUTPUT:-dist/Vardering-Av-Entreprenad-Vid-Havning-v${VERSION}.pdf}"
  mkdir -p "$(dirname "$OUTPUT")"
  typst compile --root . --input "version=${VERSION}" src/main.typ "$OUTPUT"
  echo "byggde $OUTPUT (version $VERSION)"
  exit 0
fi

# --------------------------------------------------------------------------
# Enskild komponent
# --------------------------------------------------------------------------
case "$COMPONENT" in
  titelsida|forord)
    SRC="src/${COMPONENT}.typ"
    ;;
  kapitel-0[1-9]|kapitel-1[0-5])
    NR="${COMPONENT#kapitel-}"
    SRC="$(find src/kapitel -maxdepth 1 -name "${NR}-*.typ" -print -quit)"
    ;;
  *)
    echo "fel: okänd komponent '$COMPONENT'." >&2
    echo "giltiga: titelsida forord kapitel-01 … kapitel-15" >&2
    exit 2
    ;;
esac

if [[ -z "${SRC:-}" || ! -f "$SRC" ]]; then
  echo "fel: hittade ingen källfil för komponenten '$COMPONENT'" >&2
  exit 1
fi

OUTPUT="${OUTPUT:-dist/komponenter/${COMPONENT}-v${VERSION}.pdf}"
mkdir -p "$(dirname "$OUTPUT")"

# Titelsidan är en funktion som tar versionen; övriga komponenter är innehåll.
if [[ "$COMPONENT" == "titelsida" ]]; then
  CALL="#titelsida(version: version)"
else
  CALL="#${COMPONENT}"
fi

# Typst kräver att källfilen ligger under projektroten, därför skapas
# hjälpfilen i .build/ (som är ignorerad av git).
mkdir -p .build
STUB=".build/${COMPONENT}.typ"
trap 'rm -f "$STUB"' EXIT

cat > "$STUB" <<TYP
// Genererad av scripts/build.sh – bygger komponenten "$COMPONENT" fristående.
#import "/src/lib.typ": artikel
#import "/${SRC}": ${COMPONENT}
#let version = sys.inputs.at("version", default: "${VERSION}")
#show: artikel.with(version: version)
${CALL}
TYP

typst compile --root . --input "version=${VERSION}" "$STUB" "$OUTPUT"
echo "byggde $OUTPUT (komponent $COMPONENT, version $VERSION)"
