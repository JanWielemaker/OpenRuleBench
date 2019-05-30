ALLSYS = cyc dlv drools iris jena jess ontoBroker owlim prova swi xsb yap
ALLTEST= dblp join1 join2 mondial

all:
	@echo "1. make test: run all the tests."
	@echo "2. make clean: clean generated files"
	@echo "3. check readme.txt on details on how to run the tests."

test:
	bash ./test.sh --systems $(ALLSYS) --tests $(ALLTEST)
	python result_collect.py
	latex result_large_joins.tex
	dvipdf result_large_joins.dvi

.phony: clean

clean:
	@(cd data; echo "make clean in data ..."; make clean; cd ..)
	@rm -f *~ result_large_joins.aux result_large_joins.dvi result_large_joins.log result_large_joins.pdf
	@for i in $(ALLSYS); do \
		echo "make clean in $$i ..."; \
		(cd $$i; make clean); \
	done
