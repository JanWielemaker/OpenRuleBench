TESTFILES='../data/win_upper*_swi.pl'
scriptDir='../../scripts'

(cd ../data; make syslist=swi; cd ../swi)

result_file=win_result.txt
rm -f $result_file
for i in $TESTFILES; do
    $scriptDir/script.sh $result_file swipl -g "['win.pl'], test('$i'),halt."
done
