ALLSYS = xsb yap ontobroker owlim jena jess drools dlv swi
UBA_PATH = ./LUBM_Data_Generator/uba1.7/classes

all:
	@echo "1. make data: generate owl data for LUBM test"
	@echo "2. make test: run tests for all the systems"
	@echo "3. make clean: clean generated files"
	@echo "4. check readme.txt on details on how to run the tests."

data:
	java -classpath ${UBA_PATH} edu.lehigh.swat.bench.uba.Generator -univ 50 -onto "http://www.lehigh.edu/%7Ezhp2/2004/0401/univ-bench.owl"
	mkdir data_owl
	mv University*_*.owl data_owl/

test:
	bash ./test.sh --systems $(ALLSYS)

.phony: clean

clean:
	@echo "cleaning all generated files ..."
	@rm data_owl/University*_*.owl *~
	@rm -f *~ result_lubm.aux result_lubm.dvi result_lubm.log result_lubm.pdf
	@for i in $(ALLSYS); do \
		echo "make clean in $$i ..."; \
		(cd $$i; make clean); \
	done
	