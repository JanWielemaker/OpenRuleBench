

all:
	xsb -e "[tran],go('./owl2rules/','owl2rules.P',[15,19,16,21,22,15,24,17,18,22,20,24,25,19,16,21,19,23,21,25,15,19,17,21,22,16,24,18,18,23,20,25,17,22,19,24,24,18,15,20,21,25,22,16,17,21,19,23,21,15]),halt."
	rm -f test_*_univs.pl
	cat lubmProgram.pl >> test_10_univs.pl
	cat university?_*.pl >> test_10_univs.pl
	cat lubmProgram.pl >> test_50_univs.pl
	cat university*_*.pl >> test_50_univs.pl
	rm university*_*.pl 
		
.phony: clean

clean:
	-rm *.xwam test_*_univ*.pl  swi_result*.txt *~