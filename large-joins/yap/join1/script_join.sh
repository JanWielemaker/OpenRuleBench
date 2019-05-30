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

result_file=join_result.txt
rm -f $result_file
for i in $TESTFILES; do
    echo '===================='$i'===================='
    echo $i >> $result_file
    echo 'b2' >> $result_file
    $scriptDir/scripts/script.sh $result_file yap -L join_b2.pl -- $i
    echo 'b1' >> $result_file
    $scriptDir/scripts/script.sh $result_file yap -L join_b1.pl -- $i
    echo 'a' >> $result_file
    $scriptDir/scripts/script.sh $result_file yap -L join_a.pl -- $i
done

result_file=join_bf_result.txt
rm -f $result_file
for i in $TESTFILES; do
    echo '===================='$i'===================='
    echo $i >> $result_file
    echo 'b2' >> $result_file
    $scriptDir/scripts/script.sh $result_file yap -L join_bf_b2.pl -- $i
    echo 'b1' >> $result_file
    $scriptDir/scripts/script.sh $result_file yap -L join_bf_b1.pl -- $i
    echo 'a' >> $result_file
    $scriptDir/scripts/script.sh $result_file yap -L join_bf_a.pl -- $i
done

result_file=join_fb_result.txt
rm -f $result_file
for i in $TESTFILES; do
    echo '===================='$i'===================='
    echo $i >> $result_file
    echo 'b2' >> $result_file
    $scriptDir/scripts/script.sh $result_file yap -L join_fb_b2.pl -- $i
    echo 'b1' >> $result_file
    $scriptDir/scripts/script.sh $result_file yap -L join_fb_b1.pl -- $i
    echo 'a' >> $result_file
    $scriptDir/scripts/script.sh $result_file yap -L join_fb_a.pl -- $i
done
