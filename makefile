# all the tested systems 
ALLSYS = cyc\
	dlv\
	drools\
	iris\
	jena\
	jess\
	ontoBroker\
	owlim\
	prova\
	swi\
	xsb\
	yap

# all the tests
ALLTEST = compound-terms\
	database-updates\
	indexing\
	large-joins\
	lubm\
	nonstratified-negation\
	recursion\
	stratified-negation\
	wordnet

all:
	@echo "1. make test: run all the tests."
	@echo "2. make clean: clean generated files."
	@echo "3. check http://rulebench.projects.semwebcentral.org for documentations."

test:
	bash ./test.sh --systems $(ALLSYS) --tests $(ALLTEST)

.phony: clean cleanpdf

clean:
	@echo "==== cleaning generated files (except result files) ===="
	@rm -f *~
	@for i in $(ALLTEST); do \
		echo "make clean in $$i ..."; \
		(cd $$i; make clean); \
	done
