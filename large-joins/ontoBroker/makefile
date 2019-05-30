SUBDIRS = join1 dblp_test mondial_test join2

all:
ifdef tests
	@echo 'running tests:' $(tests)
	@bash test.sh $(tests)
else
	@echo 'usage:'
	@echo '1. Make sure test datafiles are generated in ../data by (cd ../data; make syslist=ontoBroker; cd ../ontoBroker)'
	@echo '2. make tests=<test-list>'
	@echo "   <test-list>: the list of tests to be run, can be join, wine, dblp, iris, mondial"
	@echo "   such as make tests='join wine'"
	@echo '3. make clean: clean generated files'
endif

.phony: clean

clean:
	-rm -rf *~ log
	@for i in $(SUBDIRS); do \
		echo "make clean in $$i ..."; \
		(cd $$i; make clean); \
	done

