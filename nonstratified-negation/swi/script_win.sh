TESTFILES='../data/win_upper*_xsb.P'
scriptDir='../../scripts/'

# generate datafiles
for i in $TESTFILES; do
    if [ -e $i ]; then
	break
    else
	(cd ../data; make syslist=swi; cd ../swi)
    fi
done

ulimit -s 50000

result_file=win_result.txt
rm -f $result_file
for i in $TESTFILES; do
    $scriptDir/script.sh $result_file swipl --stack_limit=8g -g "[win], test('$i'),halt."
done
