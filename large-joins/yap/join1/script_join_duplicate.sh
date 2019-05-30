TESTFILES='../../data/d*_relsize*_yap_cyc.pl'
scriptDir='../../..'

# generate datafiles
for i in $TESTFILES; do
    if [ -e $i ]; then
	break
    else
	(cd ../../data/; make syslist=yap; cd ../yap/join1/)
    fi
done

result_file=join_duplicate_result.txt
rm -f $result_file
for i in $TESTFILES; do
    echo '===================='$i'===================='
    echo $i >> $result_file
    echo 'b2' >> $result_file
    $scriptDir/scripts/script.sh $result_file yap -L join_duplicate_b2.pl -- $i
    echo 'b1' >> $result_file
    $scriptDir/scripts/script.sh $result_file yap -L join_duplicate_b1.pl -- $i
    echo 'a' >> $result_file
    $scriptDir/scripts/script.sh $result_file yap -L join_duplicate_a.pl -- $i
done
