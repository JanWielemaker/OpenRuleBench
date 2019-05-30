scriptDir='../../scripts/'

# remove the result file
rm -f wine_result.txt

# decompress the data into current dir
data='../data/wine_data.tgz'
if test -e $data; then
    tar -zxvf $data
    mv wine.data wine_data.pl
else
    echo "$data does not exist, exiting ..."
    exit
fi

# run the test
$scriptDir/script.sh wine_result.txt yap -L wine.pl