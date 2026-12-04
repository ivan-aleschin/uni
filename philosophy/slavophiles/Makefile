CHROMIUM ?= chromium
TYPST ?= typst

.PHONY: all
all: presentation.pdf speech.pdf cues.pdf

presentation.pdf: index.html slides.css slides.js $(wildcard assets/*.jpg) Makefile
	@profile=$$(mktemp -d) && \
	trap 'rm -rf -- "$$profile"' EXIT && \
	$(CHROMIUM) --headless --disable-gpu --no-first-run \
		--user-data-dir="$$profile" --no-pdf-header-footer \
		--print-to-pdf="$$profile/presentation.pdf" \
		"file://$(CURDIR)/index.html" && \
	mv "$$profile/presentation.pdf" "$@"

speech.pdf: speech.typ Makefile
	$(TYPST) compile "$<" "$@"

cues.pdf: cues.typ Makefile
	$(TYPST) compile "$<" "$@"
