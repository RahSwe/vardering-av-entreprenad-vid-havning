// main.typ – monterar hela artikeln.
//
// Version skickas in av byggscriptet: typst compile --input version=1.0.0

#import "lib.typ": artikel
#import "titelsida.typ": titelsida
#import "forord.typ": forord
#import "kapitel/01-inledning.typ": kapitel-01
#import "kapitel/02-varderingens-funktion-och-kontext.typ": kapitel-02
#import "kapitel/03-forordnandet-av-varderingsnamnd.typ": kapitel-03
#import "kapitel/04-val-av-ledamot-i-varderingsnamnd.typ": kapitel-04
#import "kapitel/05-varderingsforfarandets-procedur-och-sardrag.typ": kapitel-05
#import "kapitel/06-varderingsforfarandets-ramar-och-forutsattningar.typ": kapitel-06
#import "kapitel/07-vardering-av-utfort-kontraktsarbete.typ": kapitel-07
#import "kapitel/08-vardering-av-ata-arbeten.typ": kapitel-08
#import "kapitel/09-vardering-av-fel-i-utforda-arbeten.typ": kapitel-09
#import "kapitel/10-vardering-av-skador-i-utforda-arbeten.typ": kapitel-10
#import "kapitel/11-utformningen-av-varderingsutlatandet.typ": kapitel-11
#import "kapitel/12-kostnaderna-for-varderingsforfarandet.typ": kapitel-12
#import "kapitel/13-rattelse-av-vardering-efter-varderingstidpunkten.typ": kapitel-13
#import "kapitel/14-ar-en-vardering-bindande.typ": kapitel-14
#import "kapitel/15-avslutande-ord.typ": kapitel-15

#let version = sys.inputs.at("version", default: "0.0.0-okänd")

#show: artikel.with(version: version)

#titelsida(version: version)
#forord
#kapitel-01
#kapitel-02
#kapitel-03
#kapitel-04
#kapitel-05
#kapitel-06
#kapitel-07
#kapitel-08
#kapitel-09
#kapitel-10
#kapitel-11
#kapitel-12
#kapitel-13
#kapitel-14
#kapitel-15
