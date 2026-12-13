report.pdf: report.typ ../course.typ fig/tolkatel.jpg
	typst compile --root .. report.typ $@

.PHONY: check
check: report.pdf
	python3 main.py
