# decompress the data into current dir
data='../../data/mondial_data.tgz'
if test -e $data; then
    tar -zxvf $data
    python convert.py
else
    echo "$data does not exist, exiting ..."
    exit
fi

# remove the result file
rm -f result.txt

# run the query
../../../scripts/script.sh result.txt jess mondial_test.clp