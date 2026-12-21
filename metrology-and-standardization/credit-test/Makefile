.PHONY: all check
all: main.pdf

main.pdf: $(wildcard *.typ)
	typst compile main.typ main.pdf

check: main.pdf
	python3 check.py
