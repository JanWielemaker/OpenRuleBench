source ../../sysconf/system.setup
if [ ! -e 'wn_s.dlv' ]
then
    tar -zxvf data_dlv.tgz
fi  
export scriptDir='../../scripts'
exec &> raw_results.txt

echo allSameSynset
echo "loading time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv emptyQuery.dlv > /dev/null
echo "computing time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv sameSynset.dlv > /dev/null

echo allGlosses
echo "loading time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_g.dlv emptyQuery.dlv > /dev/null
echo "computing time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_g.dlv gloss.dlv > /dev/null

echo allDirectHypernyms
echo "loading time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_hyp.dlv emptyQuery.dlv > /dev/null
echo "computing time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_hyp.dlv hypernym_direct.dlv > /dev/null

echo allHypernyms
echo "loading time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_hyp.dlv emptyQuery.dlv > /dev/null
echo "computing time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_hyp.dlv hypernym.dlv > /dev/null

echo allDirectHyponyms
echo "loading time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_hyp.dlv emptyQuery.dlv > /dev/null
echo "computing time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_hyp.dlv hyponym_direct.dlv > /dev/null

echo allHyponyms
echo "loading time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_hyp.dlv emptyQuery.dlv > /dev/null
echo "computing time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_hyp.dlv hyponym.dlv > /dev/null

echo allDirectMeronyms
echo "loading time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_mm.dlv emptyQuery.dlv > /dev/null
echo "computing time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_mm.dlv meronym_direct.dlv > /dev/null

echo allMeronyms
echo "loading time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_mm.dlv emptyQuery.dlv > /dev/null
echo "computing time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_mm.dlv meronym.dlv > /dev/null

echo allDirectHolonyms
echo "loading time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_mm.dlv emptyQuery.dlv > /dev/null
echo "computing time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_mm.dlv holonym_direct.dlv > /dev/null

echo allHolonyms
echo "loading time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_mm.dlv emptyQuery.dlv > /dev/null
echo "computing time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_mm.dlv holonym.dlv > /dev/null

echo allDirectTroponyms
echo "loading time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_ent.dlv emptyQuery.dlv > /dev/null
echo "computing time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_ent.dlv troponym_direct.dlv > /dev/null

echo allTroponyms
echo "loading time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_ent.dlv emptyQuery.dlv > /dev/null
echo "computing time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_ent.dlv troponym.dlv > /dev/null

echo allDirectAdjectiveClusters
echo "loading time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_sim.dlv emptyQuery.dlv > /dev/null
echo "computing time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_sim.dlv adjectiveCluster_direct.dlv > /dev/null

echo allAdjectiveClusters
echo "loading time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_sim.dlv emptyQuery.dlv > /dev/null
echo "computing time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_sim.dlv adjectiveCluster.dlv > /dev/null

echo allAntonyms
echo "loading time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_ant.dlv emptyQuery.dlv > /dev/null
echo "computing time:"
$scriptDir/script_dlv.sh time /usr/share/DLV/dlv -silent -stats -FC wn_s.dlv wn_ant.dlv antonym.dlv > /dev/null

python result_convert.py

rm -rf *~
