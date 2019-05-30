source ../../sysconf/system.setup
rm results.txt
javac SameSynset_topDown.java
javac TestAllGlosses_topDown.java
javac TestAllDirectHypernyms_topDown.java
javac TestAllHypernyms_topDown.java
javac TestAllDirectHyponyms_topDown.java
javac TestAllHyponyms_topDown.java
javac TestAllDirectMeronyms_topDown.java
javac TestAllMeronyms_topDown.java
javac TestAllDirectHolonyms_topDown.java
javac TestAllHolonyms_topDown.java
javac TestAllDirectTroponyms_topDown.java
javac TestAllTroponyms_topDown.java
javac TestAllDirectAdjectiveClusters_topDown.java
javac TestAllAdjectiveClusters_topDown.java
javac TestAllAntonyms_topDown.java

echo allSameSynset > raw_results.txt
../../scripts/script.sh raw_results.txt java SameSynset_topDown

echo allGlosses >> raw_results.txt
../../scripts/script.sh raw_results.txt java TestAllGlosses_topDown >> raw_results.txt

echo allDirectHypernyms >> raw_results.txt
../../scripts/script.sh raw_results.txt java TestAllDirectHypernyms_topDown >> raw_results.txt

echo allHypernyms >> raw_results.txt
../../scripts/script.sh raw_results.txt java TestAllHypernyms_topDown >> raw_results.txt

echo allDirectHyponyms >> raw_results.txt
../../scripts/script.sh raw_results.txt java TestAllDirectHyponyms_topDown >> raw_results.txt

echo allHyponyms >> raw_results.txt
../../scripts/script.sh raw_results.txt java TestAllHyponyms_topDown >> raw_results.txt

echo allDirectMeronyms >> raw_results.txt
../../scripts/script.sh raw_results.txt java TestAllDirectMeronyms_topDown >> raw_results.txt

echo allMeronyms >> raw_results.txt
../../scripts/script.sh raw_results.txt java TestAllMeronyms_topDown >> raw_results.txt

echo allDirectHolonyms >> raw_results.txt
../../scripts/script.sh raw_results.txt java TestAllDirectHolonyms_topDown >> raw_results.txt

echo allHolonyms >> raw_results.txt
../../scripts/script.sh raw_results.txt java TestAllHolonyms_topDown >> raw_results.txt

echo allDirectTroponyms >> raw_results.txt
../../scripts/script.sh raw_results.txt java TestAllDirectTroponyms_topDown >> raw_results.txt

echo allTroponyms >> raw_results.txt
../../scripts/script.sh raw_results.txt java TestAllTroponyms_topDown >> raw_results.txt

echo allDirectAdjectiveClusters >> raw_results.txt
../../scripts/script.sh raw_results.txt java TestAllDirectAdjectiveClusters_topDown >> raw_results.txt

echo allAdjectiveClusters >> raw_results.txt
../../scripts/script.sh raw_results.txt java TestAllAdjectiveClusters_topDown >> raw_results.txt

echo allAntonyms >> raw_results.txt
../../scripts/script.sh raw_results.txt java TestAllAntonyms_topDown >> raw_results.txt

python result_convert.py raw_results.txt results.txt

rm -rf *~
