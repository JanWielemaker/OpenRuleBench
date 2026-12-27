ALLSYS = dlv ontoBroker prova swi xsb
ALLTEST = ms win

all:
	@echo "1. make test: run all the tests."
	@echo "2. make clean: clean generated files"
	@echo "3. check readme.txt on details on how to run the tests."

test:
	bash ./test.sh --systems $(ALLSYS) --tests $(ALLTEST)

pdf:
	python result_collect.py
	latex result_nonstratified_negation.tex
	dvipdf result_nonstratified_negation.dvi
	xpdf result_nonstratified_negation.pdf

.phony: clean

clean:
	@echo "cleaning all generated files ..."
	@(cd data; make clean; cd ..)
	@rm -f *~ result_nonstratified_negation.aux result_nonstratified_negation.dvi result_nonstratified_negation.log result_nonstratified_negation.pdf
	@for i in $(ALLSYS); do \
		echo "make clean in $$i ..."; \
		(cd $$i; make clean); \
	done
