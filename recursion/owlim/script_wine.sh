source ../../sysconf/system.setup

# compile GettingStarted.java, the test file
javac src/GettingStarted.java

# compile the data converter, DataFormat.java, with write data in RDFS format
javac DataFormat.java

scriptDir='../../scripts'
data_file='wine_data.owlim'
result_reading='wine_result_reading.txt'
result_all='wine_result_all.txt'
result='wine_result.txt'

# generate datafiles
temp_datafile=./ontology/test.rdfs

 generate data and rules
data='../data/wine_data.tgz'
if test -e $data; then
    tar -zxvf $data
    python wine-rule-gen.py
else
    echo "$data does not exist, exiting ..."
    exit
fi

java DataFormat $data_file $temp_datafile

# getting loading time
rm -f $result_reading
cp load.conf system.conf
$scriptDir/script.sh $result_reading java -Xmx1500m -cp "$OWLIM_CLASSPATH:src" GettingStarted wine_data.owlim load.serql $result_reading

# getting results
rm -f $result_all
cp wine.conf system.conf
$scriptDir/script.sh $result_all java -Xmx1500m -cp "$OWLIM_CLASSPATH:src" GettingStarted wine_data.owlim wine.serql $result_all

rm -f $temp_datafile wine_test.pie system.conf

python result_convert.py $result_reading $result_all $result