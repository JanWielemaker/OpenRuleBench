#!/bin/bash
### source ../../sysconf/system.setup

echo 'Create Wordnet data for OntoBroker'

if [ ! -e 'wn_s.obl' ]
then
	yap -g "['../data/wn_s.pl'],[floConverter],tell('wn_s.obl'),write_s,told,halt."
fi

if [ ! -e 'wn_g.obl' ]
then
	$xsb -e "['../data/wn_g.pl'],[floConverter],tell('wn_g.obl'),write_g,told,halt."
fi

if [ ! -e 'antonym.obl' ]
then
	more antonym_program.obl > antonym.obl
	more wn_s.obl >> antonym.obl
	more ../data/wn_ant.pl >> antonym.obl
fi

if [ ! -e 'sameSynset.obl' ]
then
	more sameSynset_program.obl > sameSynset.obl
	more wn_s.obl >> sameSynset.obl
fi

if [ ! -e 'gloss.obl' ]
then
	more gloss_program.obl > gloss.obl
	more wn_s.obl >> gloss.obl
	more wn_g.obl >> gloss.obl
fi

if [ ! -e 'all_holonym.obl' ]
then
	more all_holonym_program.obl > all_holonym.obl
	more wn_s.obl >> all_holonym.obl
	more ../data/wn_mm.pl >> all_holonym.obl
fi

if [ ! -e 'holonym.obl' ]
then
	more holonym_program.obl > holonym.obl
	more wn_s.obl >> holonym.obl
	more ../data/wn_mm.pl >> holonym.obl
fi

if [ ! -e 'all_hypernym.obl' ]
then
	more all_hypernym_program.obl > all_hypernym.obl
	more wn_s.obl >> all_hypernym.obl
	more ../data/wn_hyp.pl >> all_hypernym.obl
fi

if [ ! -e 'hypernym.obl' ]
then
	more hypernym_program.obl > hypernym.obl
	more wn_s.obl >> hypernym.obl
	more ../data/wn_hyp.pl >> hypernym.obl
fi

if [ ! -e 'all_hyponym.obl' ]
then
	more all_hyponym_program.obl > all_hyponym.obl
	more wn_s.obl >> all_hyponym.obl
	more ../data/wn_hyp.pl >> all_hyponym.obl
fi

if [ ! -e 'hyponym.obl' ]
then
	more hyponym_program.obl > hyponym.obl
	more wn_s.obl >> hyponym.obl
	more ../data/wn_hyp.pl >> hyponym.obl
fi

if [ ! -e 'all_meronym.obl' ]
then
	more all_meronym_program.obl > all_meronym.obl
	more wn_s.obl >> all_meronym.obl
	more ../data/wn_mm.pl >> all_meronym.obl
fi

if [ ! -e 'meronym.obl' ]
then
	more meronym_program.obl > meronym.obl
	more ../data/wn_mm.pl >> meronym.obl
	more wn_s.obl >> meronym.obl
fi

if [ ! -e 'all_adjectiveCluster.obl' ]
then
	more all_adjectiveCluster_program.obl > all_adjectiveCluster.obl
	more wn_s.obl >> all_adjectiveCluster.obl
	more ../data/wn_sim.pl >> all_adjectiveCluster.obl
fi

if [ ! -e 'adjectiveCluster.obl' ]
then
	more adjectiveCluster_program.obl > adjectiveCluster.obl
	more wn_s.obl >> adjectiveCluster.obl
	more ../data/wn_sim.pl >> adjectiveCluster.obl
fi

if [ ! -e 'all_troponym.obl' ]
then
	more all_troponym_program.obl > all_troponym.obl
	more wn_s.obl >> all_troponym.obl
	more ../data/wn_ent.pl >> all_troponym.obl
fi

if [ ! -e 'troponym.obl' ]
then
	more troponym_program.obl > troponym.obl
	more wn_s.obl >> troponym.obl
	more ../data/wn_ent.pl >> troponym.obl
fi

rm raw_results.txt 

echo allSameSynset
echo allSameSynset > raw_results.txt
../../scripts/script.sh raw_results.txt benchmark.sh sameSynset.xml >> raw_results.txt 

echo allGlosses
echo allGlosses >> raw_results.txt
../../scripts/script.sh raw_results.txt benchmark.sh gloss.xml >> raw_results.txt 

echo allDirectHypernyms
echo allDirectHypernyms >> raw_results.txt
../../scripts/script.sh raw_results.txt benchmark.sh hypernym.xml >> raw_results.txt 

echo allHypernyms
echo allHypernyms >> raw_results.txt
../../scripts/script.sh raw_results.txt benchmark.sh all_hypernym.xml >> raw_results.txt 

echo allDirectHyponyms
echo allDirectHyponyms >> raw_results.txt
../../scripts/script.sh raw_results.txt benchmark.sh hyponym.xml >> raw_results.txt 

echo allHyponyms
echo allHyponyms >> raw_results.txt
../../scripts/script.sh raw_results.txt benchmark.sh all_hyponym.xml >> raw_results.txt 

echo allDirectMeronyms
echo allDirectMeronyms >> raw_results.txt
../../scripts/script.sh raw_results.txt benchmark.sh meronym.xml >> raw_results.txt 

echo allMeronyms
echo allMeronyms >> raw_results.txt
../../scripts/script.sh raw_results.txt benchmark.sh all_meronym.xml >> raw_results.txt 

echo allDirectHolonyms
echo allDirectHolonyms >> raw_results.txt
../../scripts/script.sh raw_results.txt benchmark.sh all_holonym.xml >> raw_results.txt 

echo allHolonyms
echo allHolonyms >> raw_results.txt
../../scripts/script.sh raw_results.txt benchmark.sh all_holonym.xml >> raw_results.txt 

echo allDirectTroponyms
echo allDirectTroponyms >> raw_results.txt
../../scripts/script.sh raw_results.txt benchmark.sh troponym.xml >> raw_results.txt 

echo allTroponyms
echo allTroponyms >> raw_results.txt
../../scripts/script.sh raw_results.txt benchmark.sh all_troponym.xml >> raw_results.txt 

echo allDirectAdjectiveClusters
echo allDirectAdjectiveClusters >> raw_results.txt
../../scripts/script.sh raw_results.txt benchmark.sh adjectiveCluster.xml >> raw_results.txt 

echo allAdjectiveClusters
echo allAdjectiveClusters >> raw_results.txt
../../scripts/script.sh raw_results.txt benchmark.sh all_adjectiveCluster.xml >> raw_results.txt 

echo allAntonyms
echo allAntonyms >> raw_results.txt
../../scripts/script.sh raw_results.txt benchmark.sh antonym.xml >> raw_results.txt 

python result_convert.py raw_results.txt results.txt

rm -rf *~
