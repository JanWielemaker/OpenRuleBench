# script dir
scriptDir='../../scripts/'

# decompress the data into current dir
data='../data/wine_data.tgz'
if test -e $data; then
    tar -zxvf $data
    python wine-convert.py
else
    echo "$data does not exist, exiting ..."
    exit
fi


# remove the result file
result_file='wine_result.txt'
rm -f $result_file

# run the test
javac Wine.java
$scriptDir/script.sh $result_file java -Xmx1500m Wine wine_data.jena wine_test_td.rules $result_file
