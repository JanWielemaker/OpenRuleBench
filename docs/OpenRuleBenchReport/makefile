main:
	latex report
	bibtex report
	latex report
	latex report
	dvipdf report.dvi
	xpdf report.pdf

.phony: clean

clean:
	-rm -f *~
	-rm -f report.aux report.bbl report.blg report.dvi report.log report.pdf report.toc report.out
