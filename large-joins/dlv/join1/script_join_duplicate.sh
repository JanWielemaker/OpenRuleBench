TESTFILES='../../data/d*_relsize*_dlv_cyc.dlv'
scriptDir='../../../scripts'

# generate datafiles
for i in $TESTFILES; do
    if [ -e $i ]; then
	break
    else
	(cd ../../data/; make syslist=dlv; cd ../dlv/join1)
    fi
done

# test for free-free (no argument binding)
# remove the result file
result_reading=join_result_reading.txt
result_all=join_duplicate_result_all.txt
result=join_duplicate_result.txt
rm -f $result $result_reading $result_all

exec &> $result_reading
for i in $TESTFILES; do
    echo $i
    echo 'b2'
    $scriptDir/script_dlv.sh ./script_aux.sh $i 
    echo 'b1'
    $scriptDir/script_dlv.sh ./script_aux.sh $i 
    echo 'a'
    $scriptDir/script_dlv.sh ./script_aux.sh $i 
done

exec &> $result_all
for i in $TESTFILES; do
    echo $i
    echo 'b2'
    $scriptDir/script_dlv.sh ./script_aux.sh $i join_b2_duplicate.dlv
    echo 'b1'
    $scriptDir/script_dlv.sh ./script_aux.sh $i join_b1_duplicate.dlv
    echo 'a'
    $scriptDir/script_dlv.sh ./script_aux.sh $i join_a_duplicate.dlv
done
python result_convert.py $result_reading $result_all $result