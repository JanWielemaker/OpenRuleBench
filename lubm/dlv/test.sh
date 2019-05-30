TESTFILES='./data_*_univs.dlv'
scriptDir='../../scripts'

# generate test data
make all

rm -f dlv_result_time.txt
exec &> dlv_result_time.txt
for i in $TESTFILES; do
    echo $i
    echo "loading"
     $scriptDir/script_dlv.sh ./script_aux.sh $i
    echo ""
    echo $i
    echo "Query1"
#    cat rules1.dlv >> test1.dlv
#    cat $i >> test1.dlv
#    $scriptDir/script_dlv.sh ./script_aux.sh test1.dlv query1.dlv
     $scriptDir/script_dlv.sh ./script_aux.sh rules1.dlv $i query1.dlv
#    rm -f test1.dlv
    echo ""
    echo $i
    echo "Query2"
#    cat rules2.dlv >> test2.dlv
#    cat $i >> test2.dlv
#    $scriptDir/script_dlv.sh ./script_aux.sh test2.dlv query2.dlv
     $scriptDir/script_dlv.sh ./script_aux.sh rules2.dlv $i query2.dlv
#    rm -f test2.dlv
    echo ""
    echo $i
    echo "Query9"
#    cat rules9.dlv >> test9.dlv
#    cat $i >> test9.dlv
#    $scriptDir/script_dlv.sh ./script_aux.sh test9.dlv query9.dlv
     $scriptDir/script_dlv.sh ./script_aux.sh rules9.dlv $i query9.dlv
#    rm -f test9.dlv
    echo ""
done

python result_convert.py

