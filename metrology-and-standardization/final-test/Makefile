.PHONY: all
all: report.pdf Тест-1_задание.pdf

report.pdf: report.typ ../course.typ
	typst compile --root .. report.typ $@

Тест-1_задание.pdf: questions.typ
	typst compile $< $@
