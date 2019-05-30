source ../../../sysconf/system.setup

scriptDir='../../../scripts/'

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
result_file='result.txt'
rm -f $result_file

# run the test
javac tests/JOIN.java
$scriptDir/script.sh $result_file java -Xmx1500m tests.JOIN mondial_data.drools mondial.drl $result_file
