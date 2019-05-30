TESTFILES='../../data/d*_relsize*_iris_cyc.iris'
scriptDir='../../..'

(cd ../../data/; make syslist=iris; cd ../iris/join1)

result_file=join_result.txt
rm -f $result_file
for i in $TESTFILES; do
    echo '===================='$i'===================='
    echo $i >> $result_file
    echo 'b2' >> $result_file
    cp $i test.iris
    cat join_a.iris >> test.iris
    ../../../scripts/script.sh raw_result.txt java -Xmx1024m org.deri.iris.demo.Demo program-file=test.iris magic-sets > raw_result.txt
    python result_convert.py $result_file
    echo 'b1' >> $result_file
    cp $i test.iris
    cat join_b1.iris >> test.iris
    ../../../scripts/script.sh raw_result.txt java -Xmx1024m org.deri.iris.demo.Demo program-file=test.iris magic-sets > raw_result.txt
    python result_convert.py $result_file
    echo 'a' >> $result_file
    cp $i test.iris
    cat join_b2.iris >> test.iris
    ../../../scripts/script.sh raw_result.txt java -Xmx1024m org.deri.iris.demo.Demo program-file=test.iris magic-sets > raw_result.txt
    python result_convert.py $result_file
done

result_file=join_bf_result.txt
rm -f $result_file
for i in $TESTFILES; do
    echo '===================='$i'===================='
    echo $i >> $result_file
    echo 'b2' >> $result_file
    cp $i test.iris
    cat join_bf_a.iris >> test.iris
    ../../../scripts/script.sh raw_result.txt java -Xmx1024m org.deri.iris.demo.Demo program-file=test.iris magic-sets > raw_result.txt
    python result_convert.py $result_file
    echo 'b1' >> $result_file
    cp $i test.iris
    cat join_bf_b1.iris >> test.iris
    ../../../scripts/script.sh raw_result.txt java -Xmx1024m org.deri.iris.demo.Demo program-file=test.iris magic-sets > raw_result.txt
    python result_convert.py $result_file
    echo 'a' >> $result_file
    cp $i test.iris
    cat join_bf_b2.iris >> test.iris
    ../../../scripts/script.sh raw_result.txt java -Xmx1024m org.deri.iris.demo.Demo program-file=test.iris magic-sets > raw_result.txt
    python result_convert.py $result_file
done

result_file=join_fb_result.txt
rm -f $result_file
for i in $TESTFILES; do
    echo '===================='$i'===================='
    echo $i >> $result_file
    echo 'b2' >> $result_file
    cp $i test.iris
    cat join_fb_a.iris >> test.iris
    ../../../scripts/script.sh raw_result.txt java -Xmx1024m org.deri.iris.demo.Demo program-file=test.iris magic-sets > raw_result.txt
    python result_convert.py $result_file
    echo 'b1' >> $result_file
    cp $i test.iris
    cat join_fb_b1.iris >> test.iris
    ../../../scripts/script.sh raw_result.txt java -Xmx1024m org.deri.iris.demo.Demo program-file=test.iris magic-sets > raw_result.txt
    python result_convert.py $result_file
    echo 'a' >> $result_file
    cp $i test.iris
    cat join_fb_b2.iris >> test.iris
    ../../../scripts/script.sh raw_result.txt java -Xmx1024m org.deri.iris.demo.Demo program-file=test.iris magic-sets > raw_result.txt
    python result_convert.py $result_file
done
