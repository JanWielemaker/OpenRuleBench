scriptDir='../../../scripts'

# decompress the data into current dir
data='../../data/dblp_data.tgz'
if test -e $data; then
    tar -zxvf $data
    python data-gen.py
else
    echo "$data does not exist, exiting ..."
    exit
fi

# remove the result file
result_file='result.txt'
rm -f $result_file

# run the test
$scriptDir/script.sh $result_file jess dblp_test.clp
