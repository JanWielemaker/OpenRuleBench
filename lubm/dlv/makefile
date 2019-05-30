

all:
	xsb -e "[tran],go('./owl2rules/','owl2rules.P',[15,19,16,21,22,15,24,17,18,22,20,24,25,19,16,21,19,23,21,25,15,19,17,21,22,16,24,18,18,23,20,25,17,22,19,24,24,18,15,20,21,25,22,16,17,21,19,23,21,15]),halt."
	rm -f data_*_univs.dlv
	cat university?_*.dlv >> data_10_univs.dlv
	cat university*_*.dlv >> data_50_univs.dlv
	rm university*_*.dlv
		
.phony: clean

clean:
	-rm *.xwam data_*_univ*.dlv  dlv_result*.txt *~
	
