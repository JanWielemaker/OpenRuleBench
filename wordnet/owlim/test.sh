#!/bin/bash
source ../../sysconf/system.setup

echo 'Create Wordnet Data for the Owlim tests'
cd ontology
source script.sh
cd ..

javac OwlimTest.java

echo allSameSynset
echo allSameSynset > raw_results.txt
echo "loading time:" >> raw_results.txt
cp sameSynset_emptyQuery.conf system.conf
cp ontology/wn_s.rdfs ontology/test.rdfs
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s.rdfs sameSynset.serql one_result.txt
cat one_result.txt >> raw_results.txt
echo "computing time:" >> raw_results.txt
cp sameSynset.conf system.conf
cp ontology/wn_s.rdfs ontology/test.rdfs
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s.rdfs sameSynset.serql one_result.txt
cat one_result.txt >> raw_results.txt

echo allGlosses
echo allGlosses >> raw_results.txt
echo "loading time:" >> raw_results.txt
cp allGlosses_emptyQuery.conf system.conf
cp ontology/wn_s_g.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_g.rdfs allGlosses.serql one_result.txt
cat one_result.txt >> raw_results.txt
echo "computing time:" >> raw_results.txt
cp allGlosses.conf system.conf
cp ontology/wn_s_g.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_g.rdfs allGlosses.serql one_result.txt
cat one_result.txt >> raw_results.txt

echo allDirectHypernyms
echo allDirectHypernyms >> raw_results.txt
echo "loading time:" >> raw_results.txt
cp allDirectHypernyms_emptyQuery.conf system.conf
cp ontology/wn_s_hyp.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_hyp.rdfs allHypernyms.serql one_result.txt
cat one_result.txt >> raw_results.txt
echo "computing time:" >> raw_results.txt
cp allDirectHypernyms.conf system.conf
cp ontology/wn_s_hyp.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_hyp.rdfs allHypernyms.serql one_result.txt
cat one_result.txt >> raw_results.txt

echo allHypernyms
echo allHypernyms >> raw_results.txt
echo "loading time:" >> raw_results.txt
cp allHypernyms_emptyQuery.conf system.conf
cp ontology/wn_s_hyp.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_hyp.rdfs allHypernyms.serql one_result.txt
cat one_result.txt >> raw_results.txt
echo "computing time:" >> raw_results.txt
cp allHypernyms.conf system.conf
cp ontology/wn_s_hyp.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_hyp.rdfs allHypernyms.serql one_result.txt
cat one_result.txt >> raw_results.txt

echo allDirectHyponyms
echo allDirectHyponyms >> raw_results.txt
echo "loading time:" >> raw_results.txt
cp allDirectHyponyms_emptyQuery.conf system.conf
cp ontology/wn_s_hyp.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_hyp.rdfs allHyponyms.serql one_result.txt
cat one_result.txt >> raw_results.txt
echo "computing time:" >> raw_results.txt
cp allDirectHyponyms.conf system.conf
cp ontology/wn_s_hyp.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_hyp.rdfs allHyponyms.serql one_result.txt
cat one_result.txt >> raw_results.txt

echo allHyponyms
echo allHyponyms >> raw_results.txt
echo "loading time:" >> raw_results.txt
cp allHyponyms_emptyQuery.conf system.conf
cp ontology/wn_s_hyp.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_hyp.rdfs allHyponyms.serql one_result.txt
cat one_result.txt >> raw_results.txt
echo "computing time:" >> raw_results.txt
cp allHyponyms.conf system.conf
cp ontology/wn_s_hyp.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_hyp.rdfs allHyponyms.serql one_result.txt
cat one_result.txt >> raw_results.txt

echo allDirectMeronyms
echo allDirectMeronyms >> raw_results.txt
echo "loading time:" >> raw_results.txt
cp allDirectMeronyms_emptyQuery.conf system.conf
cp ontology/wn_s_mm.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_mm.rdfs allMeronyms.serql one_result.txt
cat one_result.txt >> raw_results.txt
echo "computing time:" >> raw_results.txt
cp allDirectMeronyms.conf system.conf
cp ontology/wn_s_mm.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_mm.rdfs allMeronyms.serql one_result.txt
cat one_result.txt >> raw_results.txt

echo allMeronyms
echo allMeronyms >> raw_results.txt
echo "loading time:" >> raw_results.txt
cp allMeronyms_emptyQuery.conf system.conf
cp ontology/wn_s_mm.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_mm.rdfs allMeronyms.serql one_result.txt
cat one_result.txt >> raw_results.txt
echo "computing time:" >> raw_results.txt
cp allMeronyms.conf system.conf
cp ontology/wn_s_mm.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_mm.rdfs allMeronyms.serql one_result.txt
cat one_result.txt >> raw_results.txt

echo allDirectHolonyms
echo allDirectHolonyms >> raw_results.txt
echo "loading time:" >> raw_results.txt
cp allDirectHolonyms_emptyQuery.conf system.conf
cp ontology/wn_s_mm.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_mm.rdfs allHolonyms.serql one_result.txt
cat one_result.txt >> raw_results.txt
echo "computing time:" >> raw_results.txt
cp allDirectHolonyms.conf system.conf
cp ontology/wn_s_mm.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_mm.rdfs allHolonyms.serql one_result.txt
cat one_result.txt >> raw_results.txt

echo allHolonyms
echo allHolonyms >> raw_results.txt
echo "loading time:" >> raw_results.txt
cp allHolonyms_emptyQuery.conf system.conf
cp ontology/wn_s_mm.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_mm.rdfs allHolonyms.serql one_result.txt
cat one_result.txt >> raw_results.txt
echo "computing time:" >> raw_results.txt
cp allHolonyms.conf system.conf
cp ontology/wn_s_mm.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_mm.rdfs allHolonyms.serql one_result.txt
cat one_result.txt >> raw_results.txt

echo allDirectTroponyms
echo allDirectTroponyms >> raw_results.txt
echo "loading time:" >> raw_results.txt
cp allDirectTroponyms_emptyQuery.conf system.conf
cp ontology/wn_s_ent.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_ent.rdfs allTroponyms.serql one_result.txt
cat one_result.txt >> raw_results.txt
echo "computing time:" >> raw_results.txt
cp allDirectTroponyms.conf system.conf
cp ontology/wn_s_ent.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_ent.rdfs allTroponyms.serql one_result.txt
cat one_result.txt >> raw_results.txt

echo allTroponyms
echo allTroponyms >> raw_results.txt
echo "loading time:" >> raw_results.txt
cp allTroponyms_emptyQuery.conf system.conf
cp ontology/wn_s_ent.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_ent.rdfs allTroponyms.serql one_result.txt
cat one_result.txt >> raw_results.txt
echo "computing time:" >> raw_results.txt
cp allTroponyms.conf system.conf
cp ontology/wn_s_ent.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_ent.rdfs allTroponyms.serql one_result.txt
cat one_result.txt >> raw_results.txt

echo allDirectAdjectiveClusters
echo allDirectAdjectiveClusters >> raw_results.txt
echo "loading time:" >> raw_results.txt
cp allDirectAdjectiveClusters_emptyQuery.conf system.conf
cp ontology/wn_s_sim.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_sim.rdfs allDirectAdjectiveClusters.serql one_result.txt
cat one_result.txt >> raw_results.txt
echo "computing time:" >> raw_results.txt
cp allDirectAdjectiveClusters.conf system.conf
cp ontology/wn_s_sim.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_sim.rdfs allDirectAdjectiveClusters.serql one_result.txt
cat one_result.txt >> raw_results.txt

echo allAdjectiveClusters
echo allAdjectiveClusters >> raw_results.txt
echo "loading time:" >> raw_results.txt
cp allAdjectiveClusters_emptyQuery.conf system.conf
cp ontology/wn_s_sim.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_sim.rdfs allAdjectiveClusters.serql one_result.txt
cat one_result.txt >> raw_results.txt
echo "computing time:" >> raw_results.txt
cp allAdjectiveClusters.conf system.conf
cp ontology/wn_s_sim.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_sim.rdfs allAdjectiveClusters.serql one_result.txt
cat one_result.txt >> raw_results.txt

echo allAntonyms
echo allAntonyms >> raw_results.txt
echo "loading time:" >> raw_results.txt
cp allAntonyms_emptyQuery.conf system.conf
cp ontology/wn_s_ant.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_ant.rdfs allAntonyms.serql one_result.txt
cat one_result.txt >> raw_results.txt
echo "computing time:" >> raw_results.txt
cp allAntonyms.conf system.conf
cp ontology/wn_s_ant.rdfs ontology/test.rdfs 
../../scripts/script.sh raw_results.txt java OwlimTest ontology/wn_s_ant.rdfs allAntonyms.serql one_result.txt
cat one_result.txt >> raw_results.txt

python result_convert.py raw_results.txt results.txt
rm -rf *~