source ../../sysconf/system.setup

# compile GettingStarted.java, the test file
javac src/GettingStarted.java

TESTFILES='../data/upper*_pattern*_owlim.owlim'

(cd ../data; make syslist=owlim; cd ../owlim)

result_file=result.txt

rm -f $result_file
for i in $TESTFILES; do
    ../../scripts/script.sh temp_result java -cp "$OWLIM_CLASSPATH:src" GettingStarted $i query.serql temp_result
    cat temp_result >> $result_file
done

rm -f temp_result
