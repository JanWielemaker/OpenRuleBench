scriptDir='../../scripts'

rm -f sg_result_raw.txt
TESTFILES='../data/sg_d*_parsize*_sibsize*_ontoBroker_*.ontoBroker'
for i in $TESTFILES; do
    echo '===================='$i'===================='
    echo '<?xml version="1.0" encoding="UTF-8"?>'           > "$i.xml"
    echo '<ontobrokerBenchmark>'                            >> "$i.xml"
    echo '  <suite>'                                        >> "$i.xml"
    echo '    <name>sg_with_cycle</name>'                   >> "$i.xml"
    echo '    <arguments>-obl '"$i"' -configFile ../../scripts/ontoBroker/config/OntoConfig_BU_BU3.prp</arguments>'           >> "$i.xml"
    echo '    <queryfile>sg_ontoBroker.queries</queryfile>' >> "$i.xml"
    echo '  </suite>'                                       >> "$i.xml"
    echo '</ontobrokerBenchmark>'                           >> "$i.xml"
    $scriptDir/script.sh "$i.xml_results.txt" benchmark.sh "$i.xml"
    echo "${i}_output" >> sg_result_raw.txt
    cat $i.xml_results.txt >> sg_result_raw.txt
done
python result_convert.py sg_result_raw.txt sg_result.txt

rm -f sg_bf_result_raw.txt
TESTFILES='../data/sg_d*_parsize*_sibsize*_ontoBroker_*.ontoBroker'
for i in $TESTFILES; do
    echo '===================='$i'===================='
    echo '<?xml version="1.0" encoding="UTF-8"?>'           > "$i.xml"
    echo '<ontobrokerBenchmark>'                            >> "$i.xml"
    echo '  <suite>'                                        >> "$i.xml"
    echo '    <name>sg_with_cycle</name>'                   >> "$i.xml"
    echo '    <arguments>-obl '"$i"' -configFile ../../scripts/ontoBroker/config/OntoConfig_BU_BU3.prp</arguments>'           >> "$i.xml"
    echo '    <queryfile>sg_bf_ontoBroker.queries</queryfile>' >> "$i.xml"
    echo '  </suite>'                                       >> "$i.xml"
    echo '</ontobrokerBenchmark>'                           >> "$i.xml"
    $scriptDir/script.sh "$i.xml_results.txt" benchmark.sh "$i.xml"
    echo "${i}_output" >> sg_bf_result_raw.txt
    cat $i.xml_results.txt >> sg_bf_result_raw.txt
done
python result_convert.py sg_bf_result_raw.txt sg_bf_result.txt

rm -f sg_fb_result_raw.txt
TESTFILES='../data/sg_d*_parsize*_sibsize*_ontoBroker_*.ontoBroker'
for i in $TESTFILES; do
    echo '===================='$i'===================='
    echo '<?xml version="1.0" encoding="UTF-8"?>'           > "$i.xml"
    echo '<ontobrokerBenchmark>'                            >> "$i.xml"
    echo '  <suite>'                                        >> "$i.xml"
    echo '    <name>sg_with_cycle</name>'                   >> "$i.xml"
    echo '    <arguments>-obl '"$i"' -configFile ../../scripts/ontoBroker/config/OntoConfig_BU_BU3.prp</arguments>'           >> "$i.xml"
    echo '    <queryfile>sg_fb_ontoBroker.queries</queryfile>' >> "$i.xml"
    echo '  </suite>'                                       >> "$i.xml"
    echo '</ontobrokerBenchmark>'                           >> "$i.xml"
    $scriptDir/script.sh "$i.xml_results.txt" benchmark.sh "$i.xml"
    echo "${i}_output" >> sg_fb_result_raw.txt
    cat $i.xml_results.txt >> sg_fb_result_raw.txt
done
python result_convert.py sg_fb_result_raw.txt sg_fb_result.txt
