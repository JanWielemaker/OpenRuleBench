TESTFILES='../data/sg_d*_parsize*_iris_*.iris'
(cd ../data; make syslist=iris; cd ../iris)

# both args are free
result_file=sg_result.txt
rm -f $result_file
for i in $TESTFILES; do
    echo $i >> $result_file
    cp $i test.iris
    cat sg.iris >> test.iris
    ../../scripts/script.sh raw_result.txt java -Xmx1024m org.deri.iris.demo.Demo program-file=test.iris > raw_result.txt
    python result_convert.py $result_file
done

# free-bound
result_file=sg_bf_result.txt
rm -f $result_file
for i in $TESTFILES; do
    echo $i >> $result_file
    cp $i test.iris
    cat sg_bf.iris >> test.iris
    ../../scripts/script.sh raw_result.txt java -Xmx1024m org.deri.iris.demo.Demo program-file=test.iris > raw_result.txt
    python result_convert.py $result_file
done

# bound-free
result_file=sg_fb_result.txt
rm -f $result_file
for i in $TESTFILES; do
    echo $i >> $result_file
    cp $i test.iris
    cat sg_fb.iris >> test.iris
    ../../scripts/script.sh raw_result.txt java -Xmx1024m org.deri.iris.demo.Demo program-file=test.iris > raw_result.txt
    python result_convert.py $result_file
done

rm -f test.iris