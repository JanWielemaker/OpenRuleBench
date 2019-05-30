#!/bin/bash
source ../../sysconf/system.setup

if [ ! -e 'wn_s.clp' ]
then
	tar -zxvf data_jess.tgz
fi

echo allSameSynset > raw_results.txt
../../scripts/script.sh raw_results.txt $JESS_HOME/bin/jess sameSynset.clp >> raw_results.txt

echo allGlosses >> raw_results.txt
../../scripts/script.sh raw_results.txt $JESS_HOME/bin/jess testAllGlosses.clp >> raw_results.txt

echo allDirectHypernyms >> raw_results.txt
../../scripts/script.sh raw_results.txt $JESS_HOME/bin/jess testAllDirectHypernyms.clp >> raw_results.txt

echo allHypernyms >> raw_results.txt
../../scripts/script.sh raw_results.txt $JESS_HOME/bin/jess testAllHypernyms.clp >> raw_results.txt

echo allDirectHyponyms >> raw_results.txt
../../scripts/script.sh raw_results.txt $JESS_HOME/bin/jess testAllDirectHyponyms.clp >> raw_results.txt

echo allHyponyms >> raw_results.txt
../../scripts/script.sh raw_results.txt $JESS_HOME/bin/jess testAllHyponyms.clp >> raw_results.txt

echo allDirectMeronyms >> raw_results.txt
../../scripts/script.sh raw_results.txt $JESS_HOME/bin/jess testAllDirectMeronyms.clp >> raw_results.txt

echo allMeronyms >> raw_results.txt
../../scripts/script.sh raw_results.txt $JESS_HOME/bin/jess testAllMeronyms.clp >> raw_results.txt

echo allDirectHolonyms >> raw_results.txt
../../scripts/script.sh raw_results.txt $JESS_HOME/bin/jess testAllDirectHolonyms.clp >> raw_results.txt

echo allHolonyms >> raw_results.txt
../../scripts/script.sh raw_results.txt $JESS_HOME/bin/jess testAllHolonyms.clp >> raw_results.txt

echo allDirectTroponyms >> raw_results.txt
../../scripts/script.sh raw_results.txt $JESS_HOME/bin/jess testAllDirectTroponyms.clp >> raw_results.txt

echo allTroponyms >> raw_results.txt
../../scripts/script.sh raw_results.txt $JESS_HOME/bin/jess testAllTroponyms.clp >> raw_results.txt

echo allDirectAdjectiveClusters >> raw_results.txt
../../scripts/script.sh raw_results.txt $JESS_HOME/bin/jess testAllDirectAdjectiveClusters.clp >> raw_results.txt

echo allAdjectiveClusters >> raw_results.txt
../../scripts/script.sh raw_results.txt $JESS_HOME/bin/jess testAllAdjectiveClusters.clp >> raw_results.txt

echo allAntonyms >> raw_results.txt
../../scripts/script.sh raw_results.txt $JESS_HOME/bin/jess testAllAntonyms.clp >> raw_results.txt

python result_convert.py raw_results.txt results.txt

rm -rf *~
