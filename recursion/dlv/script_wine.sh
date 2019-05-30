scriptDir='../../scripts'

# decompress the data into current dir
data='../data/wine_data.tgz'
if test -e $data; then
    tar -zxvf $data
    mv wine.data wine_data.dlv
else
    echo "$data does not exist, exiting ..."
    exit
fi

# free-free
result_reading=wine_result_reading.txt
result_all=wine_result_all.txt
result=wine_result.txt
rm -f $result $result_reading $result_all

exec &> $result_reading
$scriptDir/script_dlv.sh ./script_aux.sh wine_data.dlv

exec &> $result_all
$scriptDir/script_dlv.sh ./script_aux.sh wine_data.dlv wine.dlv

python result_convert.py $result_reading $result_all $result
