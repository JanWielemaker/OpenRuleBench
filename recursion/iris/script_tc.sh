TESTFILES='../data/tc_d*_parsize*_iris_*.iris'
(cd ../data; make syslist=iris; cd ../iris)

# both args are free
result_file=tc_result.txt
rm -f $result_file
for i in $TESTFILES; do
    echo $i >> $result_file
    cp $i test.iris
    cat tc.iris >> test.iris
    ../../scripts/script.sh raw_result.txt java -Xmx1024m org.deri.iris.demo.Demo program-file=test.iris magic-sets > raw_result.txt
    python result_convert.py $result_file
done

# free-bound
result_file=tc_bf_result.txt
rm -f $result_file
for i in $TESTFILES; do
    echo $i >> $result_file
    cp $i test.iris
    cat tc_bf.iris >> test.iris
    ../../scripts/script.sh raw_result.txt java -Xmx1024m org.deri.iris.demo.Demo program-file=test.iris magic-sets > raw_result.txt
    python result_convert.py $result_file
done

# bound-free
result_file=tc_fb_result.txt
rm -f $result_file
for i in $TESTFILES; do
    echo $i >> $result_file
    cp $i test.iris
    cat tc_fb.iris >> test.iris
    ../../scripts/script.sh raw_result.txt java -Xmx1024m org.deri.iris.demo.Demo program-file=test.iris magic-sets > raw_result.txt
    python result_convert.py $result_file
done

rm -f test.iris