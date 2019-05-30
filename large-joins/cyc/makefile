SUBDIRS = dblp_test mondial_test

all:
ifdef tests
	@bash test.sh $(tests)
else
	@echo 'usage:'
	@echo '1. make tests=<test-list>'
	@echo "   <test-list>: the list of tests to be run, can be dblp, mondial"
	@echo "   such as make tests='dblp mondial'"
	@echo '2. make clean: clean generated files'
endif

.phony: clean

clean:
	@rm -f *~
	@for i in $(SUBDIRS); do \
		echo "make clean in $$i ..."; \
		(cd $$i; make clean); \
	done

