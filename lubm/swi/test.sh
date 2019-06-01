TESTFILES='./test_*_univs.P'
scriptDir='../../scripts/'

make all

result_file=swi_result_time.txt
rm -f $result_file
for i in $TESTFILES; do
    $scriptDir/script.sh $result_file swipl -g "[time_test], test('$i'),halt."
done
