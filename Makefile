# Makefile för artikeln "Värdering av entreprenad vid hävning
# (AB 04/ABT 06 kap. 8 § 5)" av Richard Sahlberg.
# Del av Publika Kontrakt (publikakontrakt.se).
# Licens för byggkoden: MIT (se LICENSE-CODE).

VERSION := $(shell tr -d ' \t\n\r' < VERSION)
PDF     := dist/Vardering-Av-Entreprenad-Vid-Havning-v$(VERSION).pdf
KOMPONENTER := titelsida forord \
	kapitel-01 kapitel-02 kapitel-03 kapitel-04 kapitel-05 kapitel-06 \
	kapitel-07 kapitel-08 kapitel-09 kapitel-10 kapitel-11 kapitel-12 \
	kapitel-13 kapitel-14 kapitel-15

.PHONY: help build verify clean komponenter watch $(KOMPONENTER)

help:
	@echo "Värdering av entreprenad vid hävning v$(VERSION)"
	@echo
	@echo "  make build         bygger $(PDF)"
	@echo "  make verify        bygger och kontrollerar den byggda PDF:en"
	@echo "  make komponenter   bygger varje underkomponent fristående"
	@echo "  make kapitel-07    bygger ett enskilt avsnitt"
	@echo "  make watch         bygger om vid varje ändring i src/"
	@echo "  make clean         tar bort byggartefakter"

build: $(PDF)

$(PDF): VERSION $(shell find src -name '*.typ' 2>/dev/null)
	@scripts/build.sh

verify: build
	@scripts/verify.sh $(PDF)

komponenter: $(KOMPONENTER)

$(KOMPONENTER):
	@scripts/build.sh --component $@

watch:
	typst watch --root . --input version=$(VERSION) src/main.typ $(PDF)

clean:
	rm -rf .build dist/komponenter
	rm -f dist/Vardering-Av-Entreprenad-Vid-Havning-v*.pdf
