allsys = dlv xsb ontoBroker

all:
ifdef syslist
	@echo 'generating data for systems: ' $(syslist)
	@echo 'generating data for Win-not-win test'
	@python win.py $(syslist)
	@echo 'generating data for Magic-set-transformation test'
	@python magicset.py $(syslist)
else
	@echo usage:
	@echo '1. make syslist=<system list>: generate data for system in <system list>'
	@echo "   such as make syslist='xsb dlv'"
	@echo '2. make allsys: generate data for all systems'
	@echo '3. make clean: remove generated data files'
endif

allsys:
	@echo 'generating data for systems: ' $(allsys)
	@echo 'generating data for Win-not-win test'
	@python win.py $(allsys)
	@echo 'generating data for Magic-set-transformation test'
	@python magicset.py $(allsys)

.phony: clean

clean:
	@rm -f *~ *.pyc win_upper* ms_d*_relsize* *ontoBroker*
