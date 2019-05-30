ALLSYS = cyc dlv drools iris jena jess ontoBroker owlim prova xsb yap

all:
	@echo "1. make test: run all the tests."
	@echo "2. make clean: clean generated files"

test:
	bash ./test.sh --systems $(ALLSYS)

pdf:
	@python result_collect.py
	@latex result_wordnet.tex
	@dvipdf result_wordnet.dvi
	@xpdf result_wordnet.pdf

.phony: clean

clean:
	@echo "cleaning all generated files ..."
	@rm -rf *~ *.aux *.dvi *.log *.pdf *# log
	@for i in $(ALLSYS); do \
		echo "make clean in $$i ..."; \
		(cd $$i; make clean); \
	done
