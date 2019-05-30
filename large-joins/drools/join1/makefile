all: 
	@echo '1. make clean: clean generated files'
	@echo '2. make test:  run the tests (join, join_duplicate)'

test:
	bash ./script_join.sh
	bash ./script_join_duplicate.sh

.phony: clean

clean:
	@rm -f tests/*.class tests/*~ *~
