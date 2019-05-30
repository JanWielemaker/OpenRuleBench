ALLSYS = dlv jess ontoBroker prova xsb yap swi
ALLTEST = bitrev puzzle queens

all:
	@echo "1. make test: run all the tests."
	@echo "2. make clean: clean generated files"
	@echo "3. check readme.txt on details on how to run the tests."

test:
	bash ./test.sh --systems $(ALLSYS) --tests $(ALLTEST)

pdf:
	python result_collect.py
	latex result_compound_terms.tex
	dvipdf result_compound_terms.dvi
	xpdf result_compound_terms.pdf

.phony: clean

clean:
	@echo "cleaning all generated files ..."
	@rm -f *~ result_compound_terms.aux result_compound_terms.dvi result_compound_terms.log result_compound_terms.pdf
	@for i in $(ALLSYS); do \
		echo "make clean in $$i ..."; \
		(cd $$i; make clean); \
	done
