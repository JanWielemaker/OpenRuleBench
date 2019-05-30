TESTFILES='./test_*_univs.pl' 
scriptDir='../../scripts/'

make all

result_file=yap_result_time.txt
rm -f $result_file
for i in $TESTFILES; do
    $scriptDir/script.sh $result_file yap -L time_test_yap.pl -- $i
done



