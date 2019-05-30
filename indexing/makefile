ALLSYS = dlv drools jena jess ontoBroker owlim prova xsb yap swi

all:
	@echo "1. make test: run all the tests."
	@echo "2. make clean: clean generated files"
	@echo "3. check readme.txt on details on how to run the tests."

test:
	bash ./test.sh --systems $(ALLSYS)

.phony: clean

pdf:
	python result_collect.py
	latex result_indexing.tex
	dvipdf result_indexing.dvi
	xpdf result_indexing.pdf

clean:
	@echo "cleaning all generated files ..."
	@(cd data; make clean; cd ..)
	@rm -f *~ result_indexing.aux result_indexing.dvi result_indexing.log result_indexing.pdf
	@for i in $(ALLSYS); do \
		echo "make clean in $$i ..."; \
		(cd $$i; make clean); \
	done
