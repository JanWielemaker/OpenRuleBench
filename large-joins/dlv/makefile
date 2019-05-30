SUBDIRS = join1 join2 dblp_test mondial_test

all:
ifdef tests
	@bash test.sh $(tests)
else
	@echo 'usage:'
	@echo "1. make sure test datafiles are generated in ../data by"
	@echo "   (cd ../data; make syslist=dlv; cd ../dlv)"
	@echo '2. make tests=<test-list>'
	@echo "   <test-list>: the list of tests to be run, can be join1,"
	@echo "   join2, dblp, mondial. such as make tests='join1 dblp'"
	@echo '3. make clean: clean generated files'
endif

.phony: clean

clean:
	@rm -f *~
	@for i in $(SUBDIRS); do \
		echo "make clean in $$i ..."; \
		(cd $$i; make clean); \
	done
