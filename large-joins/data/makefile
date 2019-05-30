allsys = dlv drools jena owlim jess xsb yap ontoBroker

all:
ifdef syslist
	@echo 'generating data for systems: ' $(syslist)
	bash script.sh $(syslist)
else
	@echo usage:
	@echo "1. make syslist=<system list>: generate data for system in"
	@echo "   <system list>, such as make syslist='xsb yap'"
	@echo '2. make allsys: generate data for all systems'
	@echo '3. make clean: remove generated data files'
endif

allsys:
	@echo 'generating data for systems: ' $(allsys)
	bash script.sh $(allsys)

.phony: clean

clean:
	@rm -f *.pyc d*_relsize* *~
	@rm -f dblp.data mondial.data
