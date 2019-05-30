scriptDir='../../scripts/'

# decompress the data into current dir
data='../data/wine_data.tgz'
if test -e $data; then
    tar -zxvf $data
    mv wine.data tests/wine.data
    cd tests
    python wine-data-gen.py
    python wine-rule-gen.py
    cd ..
else
    echo "$data does not exist, exiting ..."
    exit
fi

# remove the result file
result_file='wine_result.txt'
rm -f $result_file

# run the test
javac tests/Wine.java
$scriptDir/script.sh $result_file java -Xmx1500m tests.Wine tests/wine_data.drools tests/wine.drl $result_file
