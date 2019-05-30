TESTFILES='../data/win_upper*_xsb.P'
scriptDir='../../scripts/'

# generate datafiles
for i in $TESTFILES; do
    if [ -e $i ]; then
	break
    else
	(cd ../data; make syslist=xsb; cd ../xsb)
    fi
done

result_file=win_result.txt
rm -f $result_file
for i in $TESTFILES; do
    $scriptDir/script.sh $result_file xsb -e "[win], test('$i'),halt."
done
