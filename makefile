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
	@echo "1. make test: run the tests for the default systems of test.sh."
	@echo "2. make compare: compare XSB and SWI-Prolog, see compare/README.md."
	@echo "3. make clean: clean generated files."
	@echo "4. check http://rulebench.projects.semwebcentral.org for documentations."

test:
	bash ./test.sh

# Compare XSB and SWI-Prolog; see compare/README.md
compare:
	python3 compare/compare.py

.PHONY: all test compare clean

clean:
	@echo "==== cleaning generated files (except result files) ===="
	@rm -f *~
	@for i in $(ALLTEST); do \
		echo "make clean in $$i ..."; \
		(cd $$i; make clean); \
	done
