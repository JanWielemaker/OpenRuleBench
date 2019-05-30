scriptDir='../../..'

# remove the result file
rm -f result.txt

# decompress the data into current dir
data='../../data/dblp_data.tgz'
if test -e $data; then
    tar -zxvf $data
    mv dblp.data dblp_data.pl
else
    echo "$data does not exist, exiting ..."
    exit
fi

# run the test
$scriptDir/scripts/script.sh result.txt swipl -g "['dblp_test.pl'],halt."
