source ../../../sysconf/system.setup

scriptDir='../../../scripts/'

result_file='result.txt'
rm -f $result_file
javac tests/JOIN.java
$scriptDir/script.sh $result_file java -Xmx1500m tests.JOIN join2.drl $result_file
