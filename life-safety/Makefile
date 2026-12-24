# Конспекты к лабораторным работам по БЖД.
NOTES := $(wildcard lab-*/notes.typ)
PDF := $(NOTES:.typ=.pdf)

.PHONY: all
all: $(PDF) lab-6/calculations.pdf

lab-%/notes.pdf: lab-%/notes.typ notes-style.typ
	typst compile --root . $< $@

$(foreach file,$(PDF),$(eval $(file): $(wildcard $(dir $(file))*.png $(dir $(file))*.jpeg)))

lab-6/notes.pdf: lab-6/data.typ lab-6/plots.typ
lab-6/calculations.pdf: lab-6/calculations.typ lab-6/data.typ notes-style.typ
	typst compile --root . $< $@
