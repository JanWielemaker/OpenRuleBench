scriptDir='../../../scripts'

# decompress the data into current dir
data='../../data/mondial_data.tgz'
if test -e $data; then
    tar -zxvf $data
    python data-gen.py
else
    echo "$data does not exist, exiting ..."
    exit
fi

# remove the result file
result_reading='result_reading.txt'
result_all='result_all.txt'
result='result.txt'
rm -f $result $result_reading $result_all

# read test datafile
exec &> $result_reading
$scriptDir/script_dlv.sh ./script_aux.sh mondial_data.dlv

# run the test
exec &> $result_all
$scriptDir/script_dlv.sh ./script_aux.sh mondial_data.dlv mondial_test.dlv

# minus reading times from total times
python result_convert.py $result_reading $result_all $result
