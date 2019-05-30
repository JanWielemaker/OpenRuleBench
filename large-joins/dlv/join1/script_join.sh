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
result_reading_backup=reading_times.txt
result_all=join_result_all.txt
result=join_result.txt
rm -f $result $result_reading $result_all $result_reading_backup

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
    $scriptDir/script_dlv.sh ./script_aux.sh $i join_b2.dlv
    echo 'b1'
    $scriptDir/script_dlv.sh ./script_aux.sh $i join_b1.dlv
    echo 'a'
    $scriptDir/script_dlv.sh ./script_aux.sh $i join_a.dlv
done
cp $result_reading $result_reading_backup
python result_convert.py $result_reading $result_all $result

# test for bound-free agument bindings
# remove the result file
result_all=join_bf_result_all.txt
result=join_bf_result.txt
rm -f $result $result_all

exec &> $result_all
for i in $TESTFILES; do
    echo $i
    echo 'b2'
    $scriptDir/script_dlv.sh ./script_aux.sh $i join_b2_bf.dlv
    echo 'b1'
    $scriptDir/script_dlv.sh ./script_aux.sh $i join_b1_bf.dlv
    echo 'a'
    $scriptDir/script_dlv.sh ./script_aux.sh $i join_a_bf.dlv
done
cp $result_reading_backup $result_reading
python result_convert.py $result_reading $result_all $result

# test for free-bound agument bindings
# remove the result file
result_all=join_fb_result_all.txt
result=join_fb_result.txt
rm -f $result $result_all

exec &> $result_all
for i in $TESTFILES; do
    echo $i
    echo 'b2'
    $scriptDir/script_dlv.sh ./script_aux.sh $i join_b2_fb.dlv
    echo 'b1'
    $scriptDir/script_dlv.sh ./script_aux.sh $i join_b1_fb.dlv
    echo 'a'
    $scriptDir/script_dlv.sh ./script_aux.sh $i join_a_fb.dlv
done
cp $result_reading_backup $result_reading
python result_convert.py $result_reading $result_all $result
rm -f $result_reading_backup