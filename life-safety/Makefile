# Конспекты к лабораторным работам по БЖД.
NOTES := $(wildcard lab-*/notes.typ)
PDF := $(NOTES:.typ=.pdf)

.PHONY: all
all: $(PDF) lab-6/calculations.pdf short.pdf $(NOTES:notes.typ=short.pdf)

lab-%/notes.pdf: lab-%/notes.typ notes-style.typ
	typst compile --root . $< $@

$(foreach file,$(PDF),$(eval $(file): $(wildcard $(dir $(file))*.png)))

lab-6/notes.pdf: lab-6/data.typ lab-6/plots.typ
lab-6/calculations.pdf: lab-6/calculations.typ lab-6/data.typ notes-style.typ
	typst compile --root . $< $@

short.pdf: short.typ notes-style.typ $(NOTES:notes.typ=short.typ)
	typst compile --root . $< $@

lab-%/short.pdf: short.typ lab-%/short.typ notes-style.typ
	typst compile --root . --input lab=$* $< $@
