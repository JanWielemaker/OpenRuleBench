mv ../data/win_upper50000_ontoBroker.ontoBroker win_nonwin_cycle_01.obl
mv ../data/win_upper100000_ontoBroker.ontoBroker win_nonwin_cycle_02.obl
mv ../data/win_upper250000_ontoBroker.ontoBroker win_nonwin_cycle_03.obl
mv ../data/win_upper500000_ontoBroker.ontoBroker win_nonwin_cycle_04.obl
mv ../data/win_upper1000000_ontoBroker.ontoBroker win_nonwin_cycle_05.obl

cat win_nonwin.obl >> win_nonwin_cycle_01.obl
cat win_nonwin.obl >> win_nonwin_cycle_02.obl
cat win_nonwin.obl >> win_nonwin_cycle_03.obl
cat win_nonwin.obl >> win_nonwin_cycle_04.obl
cat win_nonwin.obl >> win_nonwin_cycle_05.obl

echo '../data/win_upper50000_ontoBroker.ontoBroker' > raw_result.txt
../../scripts/script.sh win_nonwin_cycle_01.xml_results.txt benchmark.sh win_nonwin_cycle_01.xml >> raw_results.txt 

echo '../data/win_upper100000_ontoBroker.ontoBroker' >> raw_result.txt
../../scripts/script.sh win_nonwin_cycle_02.xml_results.txt benchmark.sh win_nonwin_cycle_02.xml >> raw_results.txt 

echo '../data/win_upper250000_ontoBroker.ontoBroker' >> raw_result.txt
../../scripts/script.sh win_nonwin_cycle_03.xml_results.txt benchmark.sh win_nonwin_cycle_03.xml >> raw_results.txt 

echo '../data/win_upper500000_ontoBroker.ontoBroker' >> raw_result.txt
../../scripts/script.sh win_nonwin_cycle_04.xml_results.txt benchmark.sh win_nonwin_cycle_04.xml >> raw_results.txt 

echo '../data/win_upper1000000_ontoBroker.ontoBroker' >> raw_result.txt
../../scripts/script.sh win_nonwin_cycle_05.xml_results.txt benchmark.sh win_nonwin_cycle_05.xml >> raw_results.txt 


