allsys = xsb yap dlv jess owlim

all:
ifdef syslist
	@echo 'generating data for systems: ' $(syslist)
	@python data-gen.py $(syslist)
else
	@echo usage:
	@echo '1. make syslist=<system list>: generate data for system in <system list>'
	@echo "   such as make syslist='xsb yap'"
	@echo '2. make allsys: generate data for all systems'
	@echo '3. make clean: remove generated data files'
endif

allsys:
	@echo 'generating data for systems: ' $(allsys)
	@python data-gen.py $(allsys)

.phony: clean

clean:
	@rm -f *.pyc upper*_pattern* *~
	@echo 'removed all generated data files'
