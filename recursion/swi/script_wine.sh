scriptDir='../../scripts/'

# remove the result file
rm -f result.txt

# decompress the data into current dir
data='../data/wine_data.tgz'
if test -e $data; then
    tar -zxvf $data
    mv wine.data wine_data.P
else
    echo "$data does not exist, exiting ..."
    exit
fi

rm -f wine_result.txt

# run the test
$scriptDir/script.sh wine_result.txt swipl -g "[wine],test,halt."
