TESTFILES='./test_*_univs.pl' 
scriptDir='../../scripts/'

make all

result_file=swi_result_time.txt
rm -f $result_file
for i in $TESTFILES; do
    $scriptDir/script.sh $result_file swipl -g "[time_test_swi], test('$i','query1'),halt."
    $scriptDir/script.sh $result_file swipl -g "[time_test_swi], test('$i','query2'),halt."
    $scriptDir/script.sh $result_file swipl -g "[time_test_swi], test('$i','query9'),halt."
done



