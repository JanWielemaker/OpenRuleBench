TESTFILES='../data/win_upper*_drools.drools'
scriptDir='../../scripts'

# generate datafiles
for i in $TESTFILES; do
    if [ -e $i ]; then
	break
    else
	(cd ../data; make syslist=drools; cd ../drools)
    fi
done

result_file='win_result.txt'

javac tests/Test.java

# both args are free
rm -f $result_file
for i in $TESTFILES; do
    $scriptDir/script.sh temp_result java -Xmx1500m tests.Test $i win.drl temp_result
    cat temp_result >> $result_file
done

# delete temp_result file
rm -f temp_result
