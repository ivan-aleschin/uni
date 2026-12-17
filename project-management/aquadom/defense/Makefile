CHROMIUM ?= chromium
TYPST ?= typst

CHART := ../04-Рисунок-Диаграмма-Ишикавы-АкваДом.png

.PHONY: all
all: slides.pdf speech.pdf

$(CHART): ishikawa.typ
	$(TYPST) compile --ppi 180 "$<" "$@"
	oxipng -o 2 --strip safe "$@"

.PHONY: chart
chart: $(CHART)
	python3 embed_chart.py

slides.pdf: slides.html style.css bottle.svg $(CHART) $(wildcard ../0[23]-Рисунок-*-АкваДом.png) Makefile
	@profile=$$(mktemp -d) && \
	trap 'rm -rf -- "$$profile"' EXIT && \
	$(CHROMIUM) --headless --disable-gpu --no-first-run \
		--user-data-dir="$$profile" --no-pdf-header-footer \
		--print-to-pdf="$$profile/slides.pdf" \
		"file://$(CURDIR)/slides.html" && \
	mv "$$profile/slides.pdf" "$@"

speech.pdf: speech.typ Makefile
	$(TYPST) compile "$<" "$@"
