source ../../../sysconf/system.setup

TESTFILES='../../data/d*_relsize*_swi_cyc.swi'
scriptDir='../../..'

# generate datafiles
for i in $TESTFILES; do
    if [ -e $i ]; then
	break
    else
	(cd ../../data/; make syslist=swi)
    fi
done

result_file=join_result.txt
rm -f $result_file
for i in $TESTFILES; do
    echo '===================='$i'===================='
    echo $i >> $result_file
    echo 'b2' >> $result_file
    $scriptDir/scripts/script.sh $result_file swipl -g "[join_b2],test('$i'),halt."
    echo 'b1' >> $result_file
    $scriptDir/scripts/script.sh $result_file swipl -g "[join_b1],test('$i'),halt."
    echo 'a' >> $result_file
    $scriptDir/scripts/script.sh $result_file swipl -g "[join_a],test('$i'),halt."
done

result_file=join_bf_result.txt
rm -f $result_file
for i in $TESTFILES; do
    echo '===================='$i'===================='
    echo $i >> $result_file
    echo 'b2' >> $result_file
    $scriptDir/scripts/script.sh $result_file swipl -g "[join_bf_b2],test('$i'),halt."
    echo 'b1' >> $result_file
    $scriptDir/scripts/script.sh $result_file swipl -g "[join_bf_b1],test('$i'),halt."
    echo 'a' >> $result_file
    $scriptDir/scripts/script.sh $result_file swipl -g "[join_bf_a],test('$i'),halt."
done

result_file=join_fb_result.txt
rm -f $result_file
for i in $TESTFILES; do
    echo '===================='$i'===================='
    echo $i >> $result_file
    echo 'b2' >> $result_file
    $scriptDir/scripts/script.sh $result_file swipl -g "[join_fb_b2],test('$i'),halt."
    echo 'b1' >> $result_file
    $scriptDir/scripts/script.sh $result_file swipl -g "[join_fb_b1],test('$i'),halt."
    echo 'a' >> $result_file
    $scriptDir/scripts/script.sh $result_file swipl -g "[join_fb_a],test('$i'),halt."
done
