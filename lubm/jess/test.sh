TESTFILES='./test_10univs_query1.clp ./test_10univs_query2.clp ./test_10univs_query9.clp ./test_50univs_query1.clp ./test_50univs_query2.clp ./test_50univs_query9.clp'
#TESTFILES='./test_10univs_query1.clp'
scriptDir='../../scripts'

make all

result_file=jess_result_time.txt
rm -f $result_file
for i in $TESTFILES; do
    $scriptDir/script.sh $result_file jess $i
done

