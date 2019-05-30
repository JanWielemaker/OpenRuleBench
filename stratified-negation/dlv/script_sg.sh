TESTFILES='../data/sg_d*_parsize*_sibsize*_dlv.dlv'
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
result_all=sg_result_all.txt
result=sg_result.txt
rm -f $result $result_reading $result_all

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
python result_convert.py $result_reading $result_all $result
