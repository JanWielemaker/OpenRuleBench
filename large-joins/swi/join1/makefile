all: 
	@echo '1. make clean: clean generated files'
	@echo '2. make test:  run the tests for join'

test:
	bash ./script_join.sh
	bash ./script_join_duplicate.sh
	rm -f *~

.phony: clean

clean:
	@rm -f *~
