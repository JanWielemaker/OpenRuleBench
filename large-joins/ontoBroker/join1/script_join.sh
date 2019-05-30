cd ../../data
make syslist=ontoBroker
cd ../ontoBroker/join1

cp ../../data/d1000_relsize10000_ontoBroker_cyc.ontoBroker  d1000_relsize10000_ontoBroker_cyc.obl
cp ../../data/d1000_relsize250000_ontoBroker_cyc.ontoBroker d1000_relsize250000_ontoBroker_cyc.obl
cp ../../data/d1000_relsize50000_ontoBroker_cyc.ontoBroker  d1000_relsize50000_ontoBroker_cyc.obl

cp ../../data/d1000_relsize10000_ontoBroker_cyc.ontoBroker  duplicates_d1000_relsize10000_ontoBroker_cyc.obl
cp ../../data/d1000_relsize250000_ontoBroker_cyc.ontoBroker duplicates_d1000_relsize250000_ontoBroker_cyc.obl
cp ../../data/d1000_relsize50000_ontoBroker_cyc.ontoBroker  duplicates_d1000_relsize50000_ontoBroker_cyc.obl

less join.obl >> d1000_relsize10000_ontoBroker_cyc.obl
less join.obl >> d1000_relsize250000_ontoBroker_cyc.obl
less join.obl >> d1000_relsize50000_ontoBroker_cyc.obl

less duplicates.obl >> duplicates_d1000_relsize10000_ontoBroker_cyc.obl
less duplicates.obl >> duplicates_d1000_relsize250000_ontoBroker_cyc.obl
less duplicates.obl >> duplicates_d1000_relsize50000_ontoBroker_cyc.obl

../../../scripts/script.sh d1000_relsize10000_ontoBroker_cyc.xml_results.txt benchmark.sh d1000_relsize10000_ontoBroker_cyc.xml
../../../scripts/script.sh duplicates_d1000_relsize10000_ontoBroker_cyc.xml_results.txt benchmark.sh duplicates_d1000_relsize10000_ontoBroker_cyc.xml

../../../scripts/script.sh d1000_relsize50000_ontoBroker_cyc.xml_results.txt benchmark.sh d1000_relsize50000_ontoBroker_cyc.xml
../../../scripts/script.sh duplicates_d1000_relsize50000_ontoBroker_cyc.xml_results.txt benchmark.sh duplicates_d1000_relsize50000_ontoBroker_cyc.xml

../../../scripts/script.sh d1000_relsize250000_ontoBroker_cyc.xml_results.txt benchmark.sh d1000_relsize250000_ontoBroker_cyc.xml
../../../scripts/script.sh duplicates_d1000_relsize250000_ontoBroker_cyc.xml_results.txt benchmark.sh duplicates_d1000_relsize250000_ontoBroker_cyc.xml

rm join_bf_result.txt join_fb_result.txt join_result.txt join_duplicate_result.txt

python result_convert.py
