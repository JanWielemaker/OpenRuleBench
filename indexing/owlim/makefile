all:
	@echo 'usage:'
	@echo '1. make sure test datafiles are generated in ../data by (cd ../data; make syslist=owlim; cd ../owlim)'
	@echo '2. make test: run the test'
	@echo '3. make clean: clean generated files'

test:
	bash script.sh

.phony:
	clean

clean:
	@rm -f *~ src/*.class src/*~
