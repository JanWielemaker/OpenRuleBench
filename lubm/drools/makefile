

all:
	xsb -e "[tran],go('./owl2facts/','owl2rules.P',[15,19,16,21,22,15,24,17,18,22,20,24,25,19,16,21,19,23,21,25,15,19,17,21,22,16,24,18,18,23,20,25,17,22,19,24,24,18,15,20,21,25,22,16,17,21,19,23,21,15]),halt."
	rm -f data_*_univs.data
	cat university?_*.data >> data_10_univs.data
	cat university*_*.data >> data_50_univs.data
	rm university*_*.data

.phony: clean

clean:
	-rm tests/*.class */*.xwam data_*_univ*.data  drools_result*.txt *~