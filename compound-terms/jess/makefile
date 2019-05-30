all:
ifdef tests
	@bash test.sh $(tests)
else
	@echo 'usage:'
	@echo '1. make tests=<test-list>'
	@echo "   <test-list>: the list of tests to be run, can only be bitrev"
	@echo "   such as make tests='bitrev'"
	@echo '2. make clean: clean generated files'
endif

.phony: clean

clean:
	@rm -f *~
