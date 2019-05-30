all:
ifdef tests
	@echo 'running tests:' $(tests)
	@bash test.sh $(tests)
else
	@echo 'usage:'
	@echo '1. make tests=<test-list>'
	@echo "   <test-list>: the list of tests to be run, for OntoBroker it can only be puzzle"
	@echo '2. make clean: clean generated files'
endif

.phony: clean

clean:
	-rm -rf *~ *.xml_results.txt log
