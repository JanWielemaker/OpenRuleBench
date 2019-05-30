TESTFILES='../data/ms_d*_relsize*_xsb.P'
scriptDir='../../scripts'

# generate datafiles
for i in $TESTFILES; do
    if [ -e $i ]; then
	break
    else
	(cd ../data; make syslist=xsb; cd ../xsb)
    fi
done

result_file=magicset_result.txt
rm -f $result_file
for i in $TESTFILES; do
    $scriptDir/script.sh $result_file xsb -e "[magicset], test('$i'),halt."
done
