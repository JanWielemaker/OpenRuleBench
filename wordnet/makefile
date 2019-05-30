ALLSYS = cyc dlv drools iris jena jess ontoBroker owlim prova xsb yap swi

all:
	@echo "1. make test: run all the tests."
	@echo "2. make clean: clean generated files"

test:
	bash ./test.sh --systems $(ALLSYS)

pdf:
	@python result_collect.py
	@pdflatex result_wordnet.tex

.phony: clean

clean:
	@echo "cleaning all generated files ..."
	@rm -rf *~ *.aux *.dvi *.log *.pdf *# log
	@for i in $(ALLSYS); do \
		echo "make clean in $$i ..."; \
		(cd $$i; make clean); \
	done
