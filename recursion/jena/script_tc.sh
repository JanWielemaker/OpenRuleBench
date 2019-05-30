TESTFILES='../data/tc_d*_parsize*_jena_*.jena'
scriptDir='../../scripts/'

# generate datafiles
for i in $TESTFILES; do
    if [ -e $i ]; then
	break
    else
	(cd ../data; make syslist=jena; cd ../jena)
    fi
done

javac Test.java

# both args are free
result_file='tc_result.txt'
rm -f $result_file
for i in $TESTFILES; do
    $scriptDir/script.sh temp_result java Test $i tc.rules temp_result tc ff
    cat temp_result >> $result_file
done

# bound-free
result_file='tc_bf_result.txt'
rm -f $result_file
for i in $TESTFILES; do
    $scriptDir/script.sh temp_result java Test $i tc.rules temp_result tc bf
    cat temp_result >> $result_file
done

# free-bound
result_file='tc_fb_result.txt'
rm -f $result_file
for i in $TESTFILES; do
    $scriptDir/script.sh temp_result java Test $i tc.rules temp_result tc fb
    cat temp_result >> $result_file
done

# delete temp_result file
rm -f temp_result