TESTFILES='../data/sg_d*_parsize*_sibsize*_dlv_*.dlv'
scriptDir='../../scripts'

# generate datafiles
for i in $TESTFILES; do
    if [ -e $i ]; then
	break
    else
	(cd ../data; make syslist=dlv; cd ../dlv)
    fi
done

# free-free
result_reading=sg_result_reading.txt
result_reading_backup=reading_times.txt
result_all=sg_result_all.txt
result=sg_result.txt
rm -f $result $result_reading $result_all $result_reading_backup

exec &> $result_reading
for i in $TESTFILES; do
    echo $i
    $scriptDir/script_dlv.sh ./script_aux.sh $i
done

exec &> $result_all
for i in $TESTFILES; do
    echo $i
    $scriptDir/script_dlv.sh ./script_aux.sh $i sg.dlv
done
cp $result_reading $result_reading_backup
python result_convert.py $result_reading $result_all $result


# test for bound-free agument bindings
# remove the result file
result_all=sg_bf_result_all.txt
result=sg_bf_result.txt
rm -f $result $result_all

exec &> $result_all
for i in $TESTFILES; do
    echo $i
    $scriptDir/script_dlv.sh ./script_aux.sh $i sg_bf.dlv
done
cp $result_reading_backup $result_reading
python result_convert.py $result_reading $result_all $result

# test for free-bound agument bindings
# remove the result file
result_all=sg_fb_result_all.txt
result=sg_fb_result.txt
rm -f $result $result_all

exec &> $result_all
for i in $TESTFILES; do
    echo $i
    $scriptDir/script_dlv.sh ./script_aux.sh $i sg_fb.dlv
done
cp $result_reading_backup $result_reading
python result_convert.py $result_reading $result_all $result
rm -f $result_reading_backup
