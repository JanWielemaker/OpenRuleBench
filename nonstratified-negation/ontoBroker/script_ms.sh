mv ../data/ms_d1000_relsize10000_ontoBroker.ontoBroker magicset_01.obl
mv ../data/ms_d1000_relsize50000_ontoBroker.ontoBroker magicset_02.obl
mv ../data/ms_d1000_relsize250000_ontoBroker.ontoBroker magicset_03.obl
mv ../data/ms_d5000_relsize100000_ontoBroker.ontoBroker magicset_04.obl
mv ../data/ms_d5000_relsize500000_ontoBroker.ontoBroker magicset_05.obl

cat magicset.obl >> magicset_01.obl
cat magicset.obl >> magicset_02.obl
cat magicset.obl >> magicset_03.obl
cat magicset.obl >> magicset_04.obl
cat magicset.obl >> magicset_05.obl

echo '../data/ms_d1000_relsize10000_ontoBroker.ontoBroker' > raw_result.txt
../../scripts/script.sh magicset_01.xml_results.txt benchmark.sh magicset_01.xml > raw_results.txt 

echo '../data/ms_d1000_relsize50000_ontoBroker.ontoBroker' > raw_result.txt
../../scripts/script.sh magicset_02.xml_results.txt benchmark.sh magicset_02.xml >> raw_results.txt 

echo '../data/ms_d1000_relsize250000_ontoBroker.ontoBroker' > raw_result.txt
../../scripts/script.sh magicset_03.xml_results.txt benchmark.sh magicset_03.xml >> raw_results.txt 

echo '../data/ms_d5000_relsize100000_ontoBroker.ontoBroker' > raw_result.txt
../../scripts/script.sh magicset_04.xml_results.txt benchmark.sh magicset_04.xml >> raw_results.txt 

echo '../data/ms_d5000_relsize500000_ontoBroker.ontoBroker' > raw_result.txt
../../scripts/script.sh magicset_05.xml_results.txt benchmark.sh magicset_05.xml >> raw_results.txt 



