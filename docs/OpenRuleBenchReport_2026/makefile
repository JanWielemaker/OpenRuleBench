all: report.pdf

report.pdf: report.tex report.bib tables
	latexmk -pdf report.tex

tables: tables.py ../../compare/results.json ../../compare/engines-results.json \
	../../compare/results-tuned.json
	mkdir -p tables
	python3 tables.py
	touch tables

clean:
	latexmk -c report.tex
