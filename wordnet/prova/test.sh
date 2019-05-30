source ../../sysconf/system.setup

rm -f raw_results.txt

../../scripts/script.sh raw_results.txt prova interfaceWN.prova >> raw_results.txt

echo allSameSynset
echo allSameSynset > raw_results.txt
../../scripts/script.sh raw_results.txt prova sameSynset.prova >> raw_results.txt 

echo allGlosses
echo allGlosses >> raw_results.txt
../../scripts/script.sh raw_results.txt prova gloss.prova >> raw_results.txt 

echo allDirectHypernyms
echo allDirectHypernyms >> raw_results.txt
../../scripts/script.sh raw_results.txt prova hypernym.prova >> raw_results.txt 

echo allHypernyms
echo allHypernyms >> raw_results.txt
../../scripts/script.sh raw_results.txt prova all_hypernym.prova >> raw_results.txt 

echo allDirectHyponyms
echo allDirectHyponyms >> raw_results.txt
../../scripts/script.sh raw_results.txt prova hyponym.prova >> raw_results.txt 

echo allHyponyms
echo allHyponyms >> raw_results.txt
../../scripts/script.sh raw_results.txt prova all_hyponym.prova >> raw_results.txt 

echo allDirectMeronyms
echo allDirectMeronyms >> raw_results.txt
../../scripts/script.sh raw_results.txt prova meronym.prova >> raw_results.txt 

echo allMeronyms
echo allMeronyms >> raw_results.txt
../../scripts/script.sh raw_results.txt prova all_meronym.prova >> raw_results.txt 

echo allDirectHolonyms
echo allDirectHolonyms >> raw_results.txt
../../scripts/script.sh raw_results.txt prova all_holonym.prova >> raw_results.txt 

echo allHolonyms
echo allHolonyms >> raw_results.txt
../../scripts/script.sh raw_results.txt prova all_holonym.prova >> raw_results.txt 

echo allDirectTroponyms
echo allDirectTroponyms >> raw_results.txt
../../scripts/script.sh raw_results.txt prova troponym.prova >> raw_results.txt 

echo allTroponyms
echo allTroponyms >> raw_results.txt
../../scripts/script.sh raw_results.txt prova all_troponym.prova >> raw_results.txt 

echo allDirectAdjectiveClusters
echo allDirectAdjectiveClusters >> raw_results.txt
../../scripts/script.sh raw_results.txt prova adjectiveCluster.prova >> raw_results.txt 

echo allAdjectiveClusters
echo allAdjectiveClusters >> raw_results.txt
../../scripts/script.sh raw_results.txt prova all_adjectiveCluster.prova >> raw_results.txt 

echo allAntonyms
echo allAntonyms >> raw_results.txt
../../scripts/script.sh raw_results.txt prova antonym.prova >> raw_results.txt 

python result_convert.py raw_results.txt results.txt

rm -rf *~

