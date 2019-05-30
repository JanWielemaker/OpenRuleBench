TESTFILES='../data/sg_d*_parsize*_sibsize*_swi.pl'
scriptDir='../../scripts'

(cd ../data; make syslist=swi; cd ../swi)

result_file=sg_result.txt
rm -f $result_file
for i in $TESTFILES; do
    $scriptDir/script.sh $result_file swipl -g "['sg.pl'], test('$i'),halt."
done
