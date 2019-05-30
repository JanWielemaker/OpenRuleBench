TESTFILES='../../data/d*_relsize*_prova_cyc.prova'

result_file=join_result.txt
rm -f $result_file
for i in $TESTFILES; do
    echo '===================='$i'===================='
    echo $i >> $result_file
    more $i > test.prova
    more join.prova >> test.prova
    echo ":-eval(test1())." >> test.prova
    echo ":-eval(test2())." >> test.prova
    echo ":-eval(test3())." >> test.prova
    #../../../scripts/script.sh $result_file prova test.prova
    # The current version of Prova doesn't terminate
done

