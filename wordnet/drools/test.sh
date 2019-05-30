source ../../sysconf/system.setup
cd ../data/wordnet_sql/
echo 'Insert the Wordnet data into Mysql. Drools connect to Mysql for the Wordnet data (see tests/wordnet/data/wordnet_sql/'

cd ../../drools

javac WordNetInterface.java

cd ..
mkdir log

echo allSameSynset > raw_results.txt
../scripts/script.sh raw_results.txt java drools.WordNetInterface 1 >> raw_results.txt
echo allGlosses >> raw_results.txt
../scripts/script.sh raw_results.txt java drools.WordNetInterface 2 >> raw_results.txt
echo allDirectHypernyms >> raw_results.txt
../scripts/script.sh raw_results.txt java drools.WordNetInterface 3 >> raw_results.txt
echo allHypernyms >> raw_results.txt
../scripts/script.sh raw_results.txt java drools.WordNetInterface 4 >> raw_results.txt
echo allDirectHyponyms >> raw_results.txt
../scripts/script.sh raw_results.txt java drools.WordNetInterface 5 >> raw_results.txt
echo allHyponyms >> raw_results.txt
../scripts/script.sh raw_results.txt java drools.WordNetInterface 6 >> raw_results.txt
echo allDirectMeronyms >> raw_results.txt
../scripts/script.sh raw_results.txt java drools.WordNetInterface 7 >> raw_results.txt
echo allMeronyms >> raw_results.txt
../scripts/script.sh raw_results.txt java drools.WordNetInterface 8 >> raw_results.txt
echo allDirectHolonyms >> raw_results.txt
../scripts/script.sh raw_results.txt java drools.WordNetInterface 9 >> raw_results.txt
echo allHolonyms >> raw_results.txt
../scripts/script.sh raw_results.txt java drools.WordNetInterface 10 >> raw_results.txt
echo allDirectTroponyms >> raw_results.txt
../scripts/script.sh raw_results.txt java drools.WordNetInterface 11 >> raw_results.txt
echo allTroponyms >> raw_results.txt
../scripts/script.sh raw_results.txt java drools.WordNetInterface 12 >> raw_results.txt
echo allDirectAdjectiveClusters >> raw_results.txt
../scripts/script.sh raw_results.txt java drools.WordNetInterface 13 >> raw_results.txt
echo allAdjectiveClusters >> raw_results.txt
../scripts/script.sh raw_results.txt java drools.WordNetInterface 14 >> raw_results.txt
echo allAntonyms >> raw_results.txt
../scripts/script.sh raw_results.txt java drools.WordNetInterface 15 >> raw_results.txt

rm -rf ../log/
mv raw_results.txt drools/raw_results.txt

cd drools

python result_convert.py raw_results.txt results.txt

rm -rf *~
