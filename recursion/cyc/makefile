all:
	@echo 'usage:'
	@echo '1. make test: run all the test (tc (ff, bf, fb), sg (ff, bf, fb)'
	@echo '2. make clean: clean generated files'

.phony: clean

clean:
	-rm -f *.cyc *~

test:
	@echo 'testing transitive closure ...'
	bash ./scriptTC

	@echo 'testing same generation ...'
	#bash ./scriptSG

	python result_convert.py