SUBDIRS = join1

all:
ifdef tests
	@bash test.sh $(tests)
else
	@echo 'usage:'
	@echo '1. Make sure test datafiles are generated in ../data by (cd ../data; make syslist=owlim; cd ../owlim)'
	@echo '2. make tests=<test-list>'
	@echo "   <test-list>: the list of tests to be run, can be join1"
	@echo "   such as make tests='join1'"
	@echo '3. make clean: clean generated files'
endif

.phony: clean

clean:
	@rm -f *.class *~ src/*.class src/*~ 
	@for i in $(SUBDIRS); do \
		echo "make clean in $$i ..."; \
		(cd $$i; make clean); \
	done
