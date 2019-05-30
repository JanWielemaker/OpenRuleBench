all:
ifdef tests
	@bash test.sh $(tests)
else
	@echo 'usage:'
	@echo '1. make tests=<test-list>'
	@echo "   <test-list>: the list of tests to be run, can be bitrev, puzzle and queens"
	@echo "   such as make tests='bitrev queens'"
	@echo '2. make clean: clean generated files'
endif

.phony: clean

clean:
	@rm -f *.xwam *~
