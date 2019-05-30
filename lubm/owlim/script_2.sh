source ../../sysconf/system.setup

# compile GettingStarted.java, the test file
javac src/GettingStarted.java

TESTFILES='data_10_univs data_50_univs'
scriptDir='../../scripts'
result_file=owlim_query2_result.txt

rm -f $result_file
cp 2.conf system.conf

for i in $TESTFILES; do
    mv $i preload
    $scriptDir/script.sh temp_result java -cp "$OWLIM_CLASSPATH:src" GettingStarted $i Query2.serql temp_result
    cat temp_result >> $result_file
    mv preload $i 
    rm -f ./kb/storage.nt
done

rm -f temp_result
