TESTFILES='./test_*_univs.P'
scriptDir='../../scripts/'

make all

result_file=xsb_result_time.txt
rm -f $result_file
for i in $TESTFILES; do
    $scriptDir/script.sh $result_file xsb -e "[time_test], test('$i'),halt."
done
