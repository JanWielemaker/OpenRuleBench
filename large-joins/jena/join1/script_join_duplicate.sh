source ../../../sysconf/system.setup

TESTFILES='../../data/d*_relsize*_jena_cyc.jena'
scriptDir='../../../scripts'

# generate datafiles
for i in $TESTFILES; do
    if [ -e $i ]; then
	break
    else
	(cd ../../data/; make syslist=jena; cd ../jena/join1)
    fi
done

# both args are free
javac Test.java

result_file='join_duplicate_result.txt'
rm -f $result_file
for i in $TESTFILES; do
    echo $i >> $result_file
    echo 'b2' >> $result_file
    $scriptDir/script.sh temp_result java -Xmx1500m Test $i join_b2_duplicate.rules temp_result b2 ff
    cat temp_result >> $result_file
    rm -f temp_result

    echo 'b1' >> $result_file
    $scriptDir/script.sh temp_result java -Xmx1500m Test $i join_b1_duplicate.rules temp_result b1 ff
    cat temp_result >> $result_file
    rm -f temp_result

    echo 'a' >> $result_file
    $scriptDir/script.sh temp_result java -Xmx1500m Test $i join_a_duplicate.rules temp_result a ff
    cat temp_result >> $result_file
    rm -f temp_result
done

