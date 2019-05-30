source ../../sysconf/system.setup

# compile GettingStarted.java, the test file
javac src/GettingStarted.java

# compile the data converter, DataFormat.java, with write data in RDFS format
javac DataFormat.java

TESTFILES='../data/d*_relsize*_owlim_cyc.owlim'
scriptDir='../../scripts'
result_reading=join1/join_duplicate_result_reading.txt
result_all=join1/join_duplicate_result_all.txt
result=join1/join_duplicate_result.txt
rm -f $result_reading $result_all $result

# generate datafiles
for i in $TESTFILES; do
    if [ -e $i ]; then
	break
    else
	(cd ../data/; make syslist=owlim; cd ../owlim)
    fi
done

# the reformatted datafile
temp_datafile=./ontology/test.rdfs

# reading times
for i in $TESTFILES; do
    rm -f $temp_datafile
    filename=${i/..\/data/.\/ontology}
    java DataFormat $i $temp_datafile
    cp load.conf system.conf
    echo $filename >> $result_reading
    echo 'b2' >> $result_reading
    $scriptDir/script.sh temp_result java -Xmx1500m -cp "$OWLIM_CLASSPATH:src" GettingStarted load.serql temp_result
    cat temp_result >> $result_reading
    echo 'b1' >> $result_reading
    $scriptDir/script.sh temp_result java -Xmx1500m -cp "$OWLIM_CLASSPATH:src" GettingStarted load.serql temp_result
    cat temp_result >> $result_reading
    echo 'a' >> $result_reading
    $scriptDir/script.sh temp_result java -Xmx1500m -cp "$OWLIM_CLASSPATH:src" GettingStarted load.serql temp_result
    cat temp_result >> $result_reading
done

# computation
for i in $TESTFILES; do
    rm -f $temp_datafile
    filename=${i/..\/data/.\/ontology}
    java DataFormat $i $temp_datafile
    echo $filename >> $result_all

    # process b2
    echo 'b2' >> $result_all
    cp join1/b2_duplicate.conf system.conf
    cp join1/b2_duplicate.pie .
    $scriptDir/script.sh temp_result java -Xmx1500m -cp "$OWLIM_CLASSPATH:src" GettingStarted join1/b2.serql temp_result
    cat temp_result >> $result_all
    rm -f temp_result b2_duplicate.pie

    # process b1
    echo 'b1' >> $result_all
    cp join1/b1_duplicate.conf system.conf
    cp join1/b1_duplicate.pie .
    $scriptDir/script.sh temp_result java -Xmx1500m -cp "$OWLIM_CLASSPATH:src" GettingStarted join1/b1.serql temp_result
    cat temp_result >> $result_all
    rm -f temp_result b1_duplicate.pie

    # process a
    echo 'a' >> $result_all
    cp join1/a_duplicate.conf system.conf
    cp join1/a_duplicate.pie .
    $scriptDir/script.sh temp_result java -Xmx1500m -cp "$OWLIM_CLASSPATH:src" GettingStarted join1/a.serql temp_result
    cat temp_result >> $result_all
    rm -f temp_result a_duplicate.pie

    rm -f $temp_datafile
done

python join1/result_convert.py $result_reading $result_all $result