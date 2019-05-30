TESTFILES='../../data/d*_relsize*_xsb_cyc.P'
scriptDir='../../..'

# generate datafiles
for i in $TESTFILES; do
    if [ -e $i ]; then
	break
    else
	(cd ../../data/; make syslist=xsb; cd ../xsb/join1)
    fi
done

result_file=join_duplicate_result.txt
rm -f $result_file
for i in $TESTFILES; do
    echo '===================='$i'===================='
    echo $i >> $result_file
    echo 'b2' >> $result_file
    $scriptDir/scripts/script.sh $result_file xsb -e "[join_duplicate_b2],test('$i'),halt."
    echo 'b1' >> $result_file
    $scriptDir/scripts/script.sh $result_file xsb -e "[join_duplicate_b1],test('$i'),halt."
    echo 'a' >> $result_file
    $scriptDir/scripts/script.sh $result_file xsb -e "[join_duplicate_a],test('$i'),halt."
done
