source ../../sysconf/system.setup

# compile GettingStarted.java, the test file
javac src/GettingStarted.java

# compile the data converter, DataFormat.java, with write data in RDFS format
javac DataFormat.java

TESTFILES='../data/sg_d*_parsize*_sibsize*_owlim_*.owlim'
scriptDir='../../scripts'
result_reading=sg_result_reading.txt
result_all=sg_result_all.txt
result=sg_result.txt
rm -f $result_reading $result_all $result

# generate datafiles
for i in $TESTFILES; do
    if [ -e $i ]; then
	break
    else
	(cd ../data; make syslist=owlim; cd ../owlim)
    fi
done

# the reformatted datafile
temp_datafile=./ontology/test.rdfs

# getting loading time by using the naive rules in load.pie
cp load.conf system.conf
for i in $TESTFILES; do
    filename=${i/..\/data/.\/ontology}
    java DataFormat $i $temp_datafile
    $scriptDir/script.sh temp_result java -cp "$OWLIM_CLASSPATH:src" GettingStarted $filename load.serql temp_result
    cat temp_result >> $result_reading
done

# getting results
cp sg.conf system.conf
for i in $TESTFILES; do
    filename=${i/..\/data/.\/ontology}
    java DataFormat $i $temp_datafile
    $scriptDir/script.sh temp_result java -cp "$OWLIM_CLASSPATH:src" GettingStarted $filename sg.serql temp_result
    cat temp_result >> $result_all
done

rm -f $temp_datafile temp_result

python result_convert.py $result_reading $result_all $result