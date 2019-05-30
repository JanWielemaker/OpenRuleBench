#!/bin/bash
source ../../sysconf/system.setup

echo 'Prepare data for Iris'

if [ ! -e 'wn_s.iris' ]
then
	yap -g "['../data/wn_s.pl'],[irisConverter],write_s,halt." > wn_s.iris
fi

if [ ! -e 'wn_g.iris' ]
then
	yap -g "['../data/wn_g.pl'],[irisConverter],write_g,halt." > wn_g.iris
fi

if [ ! -e 'antonym.iris' ]
then
	more antonym_program.iris > antonym.iris
	more wn_s.iris >> antonym.iris
	more ../data/wn_ant.pl >> antonym.iris
fi

if [ ! -e 'coordinateWord.iris' ]
then
	more coordinateWord_program.iris > coordinateWord.iris
	more wn_s.iris >> coordinateWord.iris
fi

if [ ! -e 'gloss.iris' ]
then
	more gloss_program.iris > gloss.iris
	more wn_s.iris >> gloss.iris
	more wn_g.iris >> gloss.iris
fi

if [ ! -e 'holonym.iris' ]
then
	more holonym_program.iris > holonym.iris
	more wn_s.iris >> holonym.iris
	more ../data/wn_mm.pl >> holonym.iris
fi

if [ ! -e 'holonym_direct.iris' ]
then
	more holonym_direct_program.iris > holonym_direct.iris
	more wn_s.iris >> holonym_direct.iris
	more ../data/wn_mm.pl >> holonym_direct.iris
fi

if [ ! -e 'hypernym.iris' ]
then
	more hypernym_program.iris > hypernym.iris
	more wn_s.iris >> hypernym.iris
	more ../data/wn_hyp.pl >> hypernym.iris
fi

if [ ! -e 'hypernym_direct.iris' ]
then
	more hypernym_direct_program.iris > hypernym_direct.iris
	more wn_s.iris >> hypernym_direct.iris
	more ../data/wn_hyp.pl >> hypernym_direct.iris
fi

if [ ! -e 'hyponym.iris' ]
then
	more hyponym_program.iris > hyponym.iris
	more wn_s.iris >> hyponym.iris
	more ../data/wn_hyp.pl >> hyponym.iris
fi

if [ ! -e 'hyponym_direct.iris' ]
then
	more hyponym_direct_program.iris > hyponym_direct.iris
	more wn_s.iris >> hyponym_direct.iris
	more ../data/wn_hyp.pl >> hyponym_direct.iris
fi

if [ ! -e 'meronym.iris' ]
then
	more meronym_program.iris > meronym.iris
	more wn_s.iris >> meronym.iris
	more ../data/wn_mm.pl >> meronym.iris
fi

if [ ! -e 'meronym_direct.iris' ]
then
	more meronym_direct_program.iris > meronym_direct.iris
	more ../data/wn_mm.pl >> meronym_direct.iris
	more wn_s.iris >> meronym_direct.iris
fi

if [ ! -e 'similar.iris' ]
then
	more similar_program.iris > similar.iris
	more wn_s.iris >> similar.iris
	more ../data/wn_sim.pl >> similar.iris
fi

if [ ! -e 'similar_direct.iris' ]
then
	more similar_direct_program.iris > similar_direct.iris
	more wn_s.iris >> similar_direct.iris
	more ../data/wn_sim.pl >> similar_direct.iris
fi

if [ ! -e 'troponym.iris' ]
then
	more troponym_program.iris > troponym.iris
	more wn_s.iris >> troponym.iris
	more ../data/wn_ent.pl >> troponym.iris
fi

if [ ! -e 'troponym_direct.iris' ]
then
	more troponym_direct_program.iris > troponym_direct.iris
	more wn_s.iris >> troponym_direct.iris
	more ../data/wn_ent.pl >> troponym_direct.iris
fi

echo allSameSynset
echo allSameSynset > raw_results.txt
../../scripts/script.sh raw_results.txt time java -Xmx1024m org.deri.iris.demo.Demo program-file=coordinateWord.iris >> raw_results.txt

echo allGlosses
echo allGlosses >> raw_results.txt
../../scripts/script.sh raw_results.txt time java -Xmx1024m org.deri.iris.demo.Demo program-file=gloss.iris >> raw_results.txt

echo allDirectHypernyms
echo allDirectHypernyms >> raw_results.txt
../../scripts/script.sh raw_results.txt time java -Xmx1024m org.deri.iris.demo.Demo program-file=hypernym_direct.iris >> raw_results.txt

echo allHypernyms 
echo allHypernyms >> raw_results.txt
../../scripts/script.sh raw_results.txt time java -Xmx1024m org.deri.iris.demo.Demo program-file=hypernym.iris >> raw_results.txt

echo allDirectHyponyms
echo allDirectHyponyms >> raw_results.txt
../../scripts/script.sh raw_results.txt time java -Xmx1024m org.deri.iris.demo.Demo program-file=hyponym_direct.iris >> raw_results.txt

echo allHyponyms 
echo allHyponyms >> raw_results.txt
../../scripts/script.sh raw_results.txt time java -Xmx1024m org.deri.iris.demo.Demo program-file=hyponym.iris >> raw_results.txt

echo allDirectMeronyms 
echo allDirectMeronyms >> raw_results.txt
../../scripts/script.sh raw_results.txt time java -Xmx1024m org.deri.iris.demo.Demo program-file=meronym_direct.iris >> raw_results.txt

echo allMeronyms 
echo allMeronyms >> raw_results.txt
../../scripts/script.sh raw_results.txt time java -Xmx1024m org.deri.iris.demo.Demo program-file=meronym.iris >> raw_results.txt

echo allDirectHolonyms 
echo allDirectHolonyms >> raw_results.txt
../../scripts/script.sh raw_results.txt time java -Xmx1024m org.deri.iris.demo.Demo program-file=holonym_direct.iris >> raw_results.txt

echo allHolonyms 
echo allHolonyms >> raw_results.txt
../../scripts/script.sh raw_results.txt time java -Xmx1024m org.deri.iris.demo.Demo program-file=holonym.iris >> raw_results.txt

echo allDirectTroponyms
echo allDirectTroponyms >> raw_results.txt
../../scripts/script.sh raw_results.txt time java -Xmx1024m org.deri.iris.demo.Demo program-file=troponym_direct.iris >> raw_results.txt

echo allTroponyms 
echo allTroponyms >> raw_results.txt
../../scripts/script.sh raw_results.txt time java -Xmx1024m org.deri.iris.demo.Demo program-file=troponym.iris >> raw_results.txt

echo allDirectAdjectiveClusters
echo allDirectAdjectiveClusters >> raw_results.txt
../../scripts/script.sh raw_results.txt time java -Xmx1024m org.deri.iris.demo.Demo program-file=similar_direct.iris >> raw_results.txt

echo allAdjectiveClusters 
echo allAdjectiveClusters >> raw_results.txt
../../scripts/script.sh raw_results.txt time java -Xmx1024m org.deri.iris.demo.Demo program-file=similar.iris >> raw_results.txt

echo allAntonyms 
echo allAntonyms >> raw_results.txt
../../scripts/script.sh raw_results.txt time java -Xmx1024m org.deri.iris.demo.Demo program-file=antonym.iris >> raw_results.txt

python result_convert.py raw_results.txt results.txt

rm -rf *~
