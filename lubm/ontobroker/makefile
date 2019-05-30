

all:
	xsb -e "[tran],go('./owl2rules/','owl2rules.P',[15,19,16,21,22,15,24,17,18,22,20,24,25,19,16,21,19,23,21,25,15,19,17,21,22,16,24,18,18,23,20,25,17,22,19,24,24,18,15,20,21,25,22,16,17,21,19,23,21,15]),halt."
	rm -f test_*_univs_query*.obl
	rm -f data_*_univs.obl
	cat rules1.obl >> test_10_univs_query1.obl
	cat rules2.obl >> test_10_univs_query2.obl
	cat rules9.obl >> test_10_univs_query9.obl
	cat rules14.obl >> test_10_univs_query14.obl
	cat rules1.obl >> test_50_univs_query1.obl
	cat rules2.obl >> test_50_univs_query2.obl
	cat rules9.obl >> test_50_univs_query9.obl	
	cat rules14.obl >> test_50_univs_query14.obl	
	cat university?_*.obl >> data_10_univs.obl
	cat university*_*.obl >> data_50_univs.obl
	cat data_10_univs.obl >> test_10_univs_query1.obl
	cat data_10_univs.obl >> test_10_univs_query2.obl
	cat data_10_univs.obl >> test_10_univs_query9.obl
	cat data_10_univs.obl >> test_10_univs_query14.obl
	cat data_50_univs.obl >> test_50_univs_query1.obl
	cat data_50_univs.obl >> test_50_univs_query2.obl
	cat data_50_univs.obl >> test_50_univs_query9.obl
	cat data_50_univs.obl >> test_50_univs_query14.obl
	rm university*_*.obl

.phony: clean

clean:
	-rm *.xwam test_*_univ*.obl data_*_univ*.obl ontobroker_result*.txt *results.txt *~
		