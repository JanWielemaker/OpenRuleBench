source ../../sysconf/system.setup

# compile GettingStarted.java, the test file
javac src/GettingStarted.java

TESTFILES='data_10_univs data_50_univs'
scriptDir='../../scripts'
result_file=owlim_query1_result.txt

rm -f $result_file
cp 1.conf system.conf

for i in $TESTFILES; do
    mv $i preload
    echo 'the data loading time for data_*_univs query-1 equals the basic data loading time for data_*_univs'>> $result_file
    $scriptDir/script.sh temp_result java -cp "$OWLIM_CLASSPATH:src" GettingStarted $i Query1.serql temp_result
    cat temp_result >> $result_file
    mv preload $i
    rm -f ./kb/storage.nt
done

rm -f temp_result
