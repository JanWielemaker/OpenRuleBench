TESTQUERY='Query1 Query2 Query9'
scriptDir='../../scripts'

make all

javac Query.java

result_file=jena_result_time.txt
rm -f $result_file
for i in $TESTQUERY; do
    $scriptDir/script.sh temp_result java -Xmx1024m Query 10 $i temp_result
    cat temp_result >> $result_file
    rm -f temp_result
done
for i in $TESTQUERY; do
    $scriptDir/script.sh temp_result java -Xmx2048m Query 50 $i temp_result
    cat temp_result >> $result_file
    rm -f temp_result
done


