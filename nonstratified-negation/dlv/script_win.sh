TESTFILES='../data/win_upper*_dlv.dlv'
scriptDir='../../scripts'

# generate datafiles
for i in $TESTFILES; do
    if [ -e $i ]; then
	break
    else
	(cd ../data/; make syslist=dlv; cd ../dlv)
    fi
done

# remove the result file
result_reading=win_result_reading.txt
result_all=win_result_all.txt
result=win_result.txt
rm -f $result $result_reading $result_all

exec &> $result_reading
for i in $TESTFILES; do
    echo $i
    $scriptDir/script_dlv.sh ./script_aux.sh $i
done

exec &> $result_all
for i in $TESTFILES; do
    echo $i
    $scriptDir/script_dlv.sh ./script_aux.sh $i win.dlv
done
python result_convert.py $result_reading $result_all $result
