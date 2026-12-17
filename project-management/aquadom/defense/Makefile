CHROMIUM ?= chromium
TYPST ?= typst

.PHONY: all
all: slides.pdf speech.pdf

slides.pdf: slides.html style.css bottle.svg $(wildcard ../*-Рисунок-*-АкваДом.png) Makefile
	@profile=$$(mktemp -d) && \
	trap 'rm -rf -- "$$profile"' EXIT && \
	$(CHROMIUM) --headless --disable-gpu --no-first-run \
		--user-data-dir="$$profile" --no-pdf-header-footer \
		--print-to-pdf="$$profile/slides.pdf" \
		"file://$(CURDIR)/slides.html" && \
	mv "$$profile/slides.pdf" "$@"

speech.pdf: speech.typ Makefile
	$(TYPST) compile "$<" "$@"
