source ../../../sysconf/system.setup

TESTFILES='../../data/d*_relsize*_drools_cyc.drools'
scriptDir='../../../scripts/'

# generate datafiles
for i in $TESTFILES; do
    if [ -e $i ]; then
	break
    else
	(cd ../../data/; make syslist=drools; cd ../drools/join1)
    fi
done

# both args are free
result_file='join_duplicate_result.txt'
rm -f $result_file
javac tests/JOIN.java
for i in $TESTFILES; do
    echo $i >> $result_file
    echo 'b2' >> $result_file
    $scriptDir/script.sh temp_result java -Xmx1500m tests.JOIN $i b2_duplicate.drl temp_result
    cat temp_result >> $result_file
    rm -f temp_result

    echo 'b1' >> $result_file
    $scriptDir/script.sh temp_result java -Xmx1500m tests.JOIN $i b1_duplicate.drl temp_result
    cat temp_result >> $result_file
    rm -f temp_result

    echo 'a' >> $result_file
    $scriptDir/script.sh temp_result java -Xmx1500m tests.JOIN $i a_duplicate.drl temp_result
    cat temp_result >> $result_file
    rm -f temp_result
done


