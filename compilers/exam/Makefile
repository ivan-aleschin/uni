TYPST ?= typst

answers.pdf: answers.typ Makefile
	$(TYPST) compile --creation-timestamp 0 "$<" "$@"
