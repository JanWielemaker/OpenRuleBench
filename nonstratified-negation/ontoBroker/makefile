all:
ifdef tests
	@bash test.sh $(tests)
else
	@echo 'usage:'
	@echo '1. Make sure test datafiles are generated in ../data by (cd ../data; make syslist=ontoBroker; cd ../ontoBroker)'
	@echo '2. make tests=<test-list>'
	@echo '   <test-list>: the list of tests to be run, can be win or ms for win-nowin and magic sets transformation tests respectively'
	@echo "   such as make tests='win ms'"
	@echo '3. make clean: clean generated files'
endif

.phony: clean

clean:
	@rm -rf *~ log win_nonwin_*_*.obl magicset_*.obl

