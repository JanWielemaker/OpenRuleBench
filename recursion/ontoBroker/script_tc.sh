rm -f ../data/*ontoBroker*.xml
TESTFILES='../data/tc_d*_parsize*_ontoBroker_*.ontoBroker'

rm -f tc_result_raw.txt
for i in $TESTFILES; do
    echo '===================='$i'===================='
    echo '<?xml version="1.0" encoding="UTF-8"?>'           > "$i.xml"
    echo '<ontobrokerBenchmark>'                            >> "$i.xml"
    echo '  <suite>'                                        >> "$i.xml"
    echo '    <name>tc_with_cycle</name>'                   >> "$i.xml"
    # same for cyc, nocyc!
    if echo "$i" | grep -q "nocyc"
	  then  #"nocyc" -> OntoConfig_QSQ.prp???
      echo '    <arguments>-obl '"$i"' -configFile ../../scripts/ontoBroker/config/OntoConfig_BU_BU2.prp</arguments>' >> "$i.xml"
	  else  #"cyc"   -> DMS/BU3
      echo '    <arguments>-obl '"$i"' -configFile ../../scripts/ontoBroker/config/OntoConfig_BU_BU2.prp</arguments>' >> "$i.xml"
	  fi    
    echo '    <queryfile>tc_ontoBroker.queries</queryfile>' >> "$i.xml"
    echo '  </suite>'                                       >> "$i.xml"
    echo '</ontobrokerBenchmark>'                           >> "$i.xml"
    ../../scripts/script.sh "$i.xml_results.txt" benchmark.sh "$i.xml"
    echo "${i}_output" >> tc_result_raw.txt
    cat $i.xml_results.txt >> tc_result_raw.txt
done
python result_convert.py tc_result_raw.txt tc_result.txt 

rm -f tc_bf_result_raw.txt
for i in $TESTFILES; do
    echo '===================='$i'===================='
    echo '<?xml version="1.0" encoding="UTF-8"?>'           > "$i.xml"
    echo '<ontobrokerBenchmark>'                            >> "$i.xml"
    echo '  <suite>'                                        >> "$i.xml"
    echo '    <name>tc_with_cycle</name>'                   >> "$i.xml"
    if echo "$i" | grep -q "nocyc"
	  then  #"nocyc" -> OntoConfig_QSQ.prp???
      echo '    <arguments>-obl '"$i"' -configFile ../../scripts/ontoBroker/config/OntoConfig_BU_BU2.prp</arguments>' >> "$i.xml"
	  else  #"cyc"   -> DMS/BU3
      echo '    <arguments>-obl '"$i"' -configFile ../../scripts/ontoBroker/config/OntoConfig_BU_BU2.prp</arguments>' >> "$i.xml"
	  fi    
    echo '    <queryfile>tc_bf_ontoBroker.queries</queryfile>' >> "$i.xml"
    echo '  </suite>'                                       >> "$i.xml"
    echo '</ontobrokerBenchmark>'                           >> "$i.xml"
    ../../scripts/script.sh "$i.xml_results.txt" benchmark.sh "$i.xml"
    echo "${i}_output" >> tc_bf_result_raw.txt
    cat $i.xml_results.txt >> tc_bf_result_raw.txt
done
python result_convert.py tc_bf_result_raw.txt tc_bf_result.txt 

rm -f tc_fb_result_raw.txt
for i in $TESTFILES; do
    echo '===================='$i'===================='
    echo '<?xml version="1.0" encoding="UTF-8"?>'           > "$i.xml"
    echo '<ontobrokerBenchmark>'                            >> "$i.xml"
    echo '  <suite>'                                        >> "$i.xml"
    echo '    <name>tc_with_cycle</name>'                   >> "$i.xml"
    echo '    <arguments>-obl '"$i"'</arguments>'           >> "$i.xml"
    echo '    <queryfile>tc_fb_ontoBroker.queries</queryfile>' >> "$i.xml"
    echo '  </suite>'                                       >> "$i.xml"
    echo '</ontobrokerBenchmark>'                           >> "$i.xml"
    ../../scripts/script.sh "$i.xml_results.txt" benchmark.sh "$i.xml"
    echo "${i}_output" >> tc_fb_result_raw.txt
    cat $i.xml_results.txt >> tc_fb_result_raw.txt
done
python result_convert.py tc_fb_result_raw.txt tc_fb_result.txt 
