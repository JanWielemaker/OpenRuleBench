all: report.pdf

report.pdf: report.tex report.bib tables charts
	latexmk -pdf report.tex

tables: tables.py ../../compare/results.json ../../compare/engines-results.json \
	../../compare/results-original.json ../../compare/micro-results.json \
	../../compare/permute-timing.json ../../compare/permute-search.json \
	../../compare/permute-results.json ../../compare/permute-results-1.json
	mkdir -p tables
	python3 tables.py
	touch tables

charts: charts.sh ../../compare/results.json ../../compare/results-variant.json \
	../../compare/engines-results.json
	bash charts.sh
	touch charts

clean:
	latexmk -c report.tex
