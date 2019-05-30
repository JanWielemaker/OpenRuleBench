# decompress the data into current dir
data='../data/wine_data.tgz'
if test -e $data; then
    tar -zxvf $data
    python wine-rule-gen.py wine.data wine_data.clp wine_test.raw wine_test.clp
else
    echo "$data does not exist, exiting ..."
    exit
fi

# copy the time file 
cat wine_time.clp >> wine_test.clp

# remove the result file
rm -f wine_result.txt

# run the query
../../scripts/script.sh wine_result.txt jess wine_test.clp