.PHONY: all
all: slides.pdf speech.pdf

%.pdf: %.typ common.typ
	typst compile $< $@

slides.pdf: $(wildcard assets/*)
