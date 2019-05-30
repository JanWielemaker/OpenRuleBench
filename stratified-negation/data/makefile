allsys = dlv jess xsb yap drools ontoBroker

all:
ifdef syslist
	@echo 'generating data for systems: ' $(syslist)
	@echo 'generating data for same generation test ...'
	@python sg.py $(syslist)
	@echo 'generating data for win-nonwin ...'
	@python win.py $(syslist)
else
	@echo usage:
	@echo '1. make syslist=<system list>: generate data for system in <system list>'
	@echo '   <system list> can only contain: ' $(allsys)
	@echo "   such as make syslist='xsb yap'"
	@echo '2. make allsys: generate data for all systems'
	@echo '3. make clean: remove generated data files'
endif

allsys:
	@echo 'generating data for systems: ' $(allsys)
	@echo 'generating data for same generation test ...'
	@python sg.py $(allsys)
	@echo 'generating data for win-nonwin ...'
	@python win.py $(allsys)

.phony: clean

clean:
	@rm -f *.pyc win_upper* sg_d* *~ 
	@echo 'removed all generated data files'
