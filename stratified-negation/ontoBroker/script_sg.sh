mv ../data/sg_d500_parsize5000_sibsize1000_ontoBroker.ontoBroker sg_with_cycle_01.obl
mv ../data/sg_d500_parsize10000_sibsize2000_ontoBroker.ontoBroker sg_with_cycle_02.obl
mv ../data/sg_d500_parsize20000_sibsize4000_ontoBroker.ontoBroker sg_with_cycle_03.obl
mv ../data/sg_d1000_parsize5000_sibsize1000_ontoBroker.ontoBroker sg_with_cycle_04.obl
mv ../data/sg_d1000_parsize10000_sibsize2000_ontoBroker.ontoBroker sg_with_cycle_05.obl

cat sg.obl >> sg_with_cycle_01.obl
cat sg.obl >> sg_with_cycle_02.obl
cat sg.obl >> sg_with_cycle_03.obl
cat sg.obl >> sg_with_cycle_04.obl
cat sg.obl >> sg_with_cycle_05.obl

rm raw_results.txt

../../scripts/script.sh sg_with_cycle_01.xml_results.txt benchmark.sh sg_with_cycle_01.xml > raw_results.txt 
../../scripts/script.sh sg_with_cycle_02.xml_results.txt benchmark.sh sg_with_cycle_02.xml >> raw_results.txt 
../../scripts/script.sh sg_with_cycle_03.xml_results.txt benchmark.sh sg_with_cycle_03.xml >> raw_results.txt 
../../scripts/script.sh sg_with_cycle_04.xml_results.txt benchmark.sh sg_with_cycle_04.xml >> raw_results.txt 
../../scripts/script.sh sg_with_cycle_05.xml_results.txt benchmark.sh sg_with_cycle_05.xml >> raw_results.txt 
