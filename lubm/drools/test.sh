TESTQUERY='Query1.drl Query2.drl Query9.drl '
scriptDir='../../scripts'

make all

javac tests/Query.java

result_file=drools_result_time.txt
rm -f $result_file
for i in $TESTQUERY; do
    $scriptDir/script.sh temp_result java -Xmx1024m tests.Query $i data_10_univs.data temp_result
    cat temp_result >> $result_file
    rm -f temp_result
done
for i in $TESTQUERY; do
    $scriptDir/script.sh temp_result java -Xmx2048m tests.Query $i data_50_univs.data temp_result
    cat temp_result >> $result_file
    rm -f temp_result
done


