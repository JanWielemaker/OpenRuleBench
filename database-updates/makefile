ALLSYS = dlv ontoBroker prova swi xsb yap

all:
	@echo "1. make test: run all the tests."
	@echo "2. make clean: clean generated files"
	@echo "3. check readme.txt on details on how to run the tests."

test:
	@echo "The test scripts for this tests are not finished yet. Not all systems are"
	@echo "tested due to time limit."

#	bash ./test.sh --systems $(ALLSYS)

pdf:
	#python result_collect.py
	latex result_database_updates.tex
	dvipdf result_database_updates.dvi
	xpdf result_database_updates.pdf

.phony: clean

clean:
	@echo "cleaning all generated files ..."
	@(cd data; make clean; cd ..)
	@rm -f *~ result_database_updates.aux result_database_updates.dvi result_database_updates.log result_database_updates.pdf
	@for i in $(ALLSYS); do \
		echo "make clean in $$i ..."; \
		(cd $$i; make clean); \
	done
