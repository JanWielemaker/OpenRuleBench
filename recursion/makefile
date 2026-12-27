ALLSYS = cyc dlv drools jena jess ontoBroker owlim prova swi xsb yap
ALLTEST = tc sg wine

all:
	@echo "1. make test: run all the tests."
	@echo "2. make clean: clean generated files"
	@echo "3. check readme.txt on details on how to run the tests."

test:
	bash ./test.sh --systems $(ALLSYS) --tests $(ALLTEST)

pdf:
	python result_collect.py
	latex result_recursion.tex
	dvipdf result_recursion.dvi
	xpdf result_recursion.pdf

.phony: clean

clean:
	@echo "cleaning all generated files ..."
	@(cd data; make clean; cd ..)
	@rm -f *~ result_recursion.aux result_recursion.dvi result_recursion.log result_recursion.pdf
	@for i in $(ALLSYS); do \
		echo "make clean in $$i ..."; \
		(cd $$i; make clean); \
	done
