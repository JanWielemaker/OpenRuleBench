all:
ifdef tests
	@bash test.sh $(tests)
else
	@echo 'usage:'
	@echo '1. Make sure test datafiles are generated in ../data by (cd ../data; make sys=jena; cd ../jena)'
	@echo '2. make tests=<test-list>'
	@echo '   <test-list>: the list of tests to be run, can be tc, sg or wine'
	@echo "   such as make tests='tc sg'"
	@echo '3. make clean: clean generated files'
endif

.phony: clean

clean:
	@rm -f *.class wine.data wine_test_bu.rules wine_test_td.rules wine_data.jena *~
