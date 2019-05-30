source ../../sysconf/system.setup
if [ ! -e 'wordnet_data.cyc' ]
then
    echo 'generate data in Cyc (Lisp) format with a script from the Wordnet data directory'
    yap -g "[generatorWordNet],genCyc('wordnet_data.cyc'),halt."
    echo ' All Cyc data for wordnet is generated '
    echo '-------------------------------------------------------'
fi

test_wordnet=allSameSynset
echo "${test_wordnet} test"
../../scripts/script.sh ${test_wordnet}_result.txt run-cyc.sh < ${test_wordnet}.cyc > ${test_wordnet}_result.txt
echo "${test_wordnet}" > results.txt
python result_convert.py ${test_wordnet}_result.txt results.txt

test_wordnet=allGlosses
echo "${test_wordnet} test"
../../scripts/script.sh ${test_wordnet}_result.txt run-cyc.sh < ${test_wordnet}.cyc > ${test_wordnet}_result.txt
echo "${test_wordnet}" >> results.txt
python result_convert.py ${test_wordnet}_result.txt results.txt

test_wordnet=allDirectHypernyms
echo "${test_wordnet} test"
../../scripts/script.sh ${test_wordnet}_result.txt run-cyc.sh < ${test_wordnet}.cyc > ${test_wordnet}_result.txt
echo "${test_wordnet}" >> results.txt
python result_convert.py ${test_wordnet}_result.txt results.txt

test_wordnet=allHypernyms
echo "${test_wordnet} test"
../../scripts/script.sh ${test_wordnet}_result.txt run-cyc.sh < ${test_wordnet}.cyc > ${test_wordnet}_result.txt
echo "${test_wordnet}" >> results.txt
python result_convert.py ${test_wordnet}_result.txt results.txt

test_wordnet=allDirectHyponyms
echo "${test_wordnet} test"
../../scripts/script.sh ${test_wordnet}_result.txt run-cyc.sh < ${test_wordnet}.cyc > ${test_wordnet}_result.txt
echo "${test_wordnet}" >> results.txt
python result_convert.py ${test_wordnet}_result.txt results.txt

test_wordnet=allHyponyms
echo "${test_wordnet} test"
../../scripts/script.sh ${test_wordnet}_result.txt run-cyc.sh < ${test_wordnet}.cyc > ${test_wordnet}_result.txt
echo "${test_wordnet}" >> results.txt
python result_convert.py ${test_wordnet}_result.txt results.txt

test_wordnet=allDirectMeronyms
echo "${test_wordnet} test"
../../scripts/script.sh ${test_wordnet}_result.txt run-cyc.sh < ${test_wordnet}.cyc > ${test_wordnet}_result.txt
echo "${test_wordnet}" >> results.txt
python result_convert.py ${test_wordnet}_result.txt results.txt

test_wordnet=allMeronyms
echo "${test_wordnet} test"
../../scripts/script.sh ${test_wordnet}_result.txt run-cyc.sh < ${test_wordnet}.cyc > ${test_wordnet}_result.txt
echo "${test_wordnet}" >> results.txt
python result_convert.py ${test_wordnet}_result.txt results.txt

test_wordnet=allDirectHolonyms
echo "${test_wordnet} test"
../../scripts/script.sh ${test_wordnet}_result.txt run-cyc.sh < ${test_wordnet}.cyc > ${test_wordnet}_result.txt
echo "${test_wordnet}" >> results.txt
python result_convert.py ${test_wordnet}_result.txt results.txt

test_wordnet=allHolonyms
echo "${test_wordnet} test"
../../scripts/script.sh ${test_wordnet}_result.txt run-cyc.sh < ${test_wordnet}.cyc > ${test_wordnet}_result.txt
echo "${test_wordnet}" >> results.txt
python result_convert.py ${test_wordnet}_result.txt results.txt

test_wordnet=allDirectTroponyms
echo "${test_wordnet} test"
../../scripts/script.sh ${test_wordnet}_result.txt run-cyc.sh < ${test_wordnet}.cyc > ${test_wordnet}_result.txt
echo "${test_wordnet}" >> results.txt
python result_convert.py ${test_wordnet}_result.txt results.txt

test_wordnet=allTroponyms
echo "${test_wordnet} test"
../../scripts/script.sh ${test_wordnet}_result.txt run-cyc.sh < ${test_wordnet}.cyc > ${test_wordnet}_result.txt
echo "${test_wordnet}" >> results.txt
python result_convert.py ${test_wordnet}_result.txt results.txt

test_wordnet=allDirectAdjectiveClusters
echo "${test_wordnet} test"
../../scripts/script.sh ${test_wordnet}_result.txt run-cyc.sh < ${test_wordnet}.cyc > ${test_wordnet}_result.txt
echo "${test_wordnet}" >> results.txt
python result_convert.py ${test_wordnet}_result.txt results.txt

test_wordnet=allAdjectiveClusters
echo "${test_wordnet} test"
../../scripts/script.sh ${test_wordnet}_result.txt run-cyc.sh < ${test_wordnet}.cyc > ${test_wordnet}_result.txt
echo "${test_wordnet}" >> results.txt
python result_convert.py ${test_wordnet}_result.txt results.txt

test_wordnet=allAntonyms
echo "${test_wordnet} test"
../../scripts/script.sh ${test_wordnet}_result.txt run-cyc.sh < ${test_wordnet}.cyc > ${test_wordnet}_result.txt
echo "${test_wordnet}" >> results.txt
python result_convert.py ${test_wordnet}_result.txt results.txt

rm -rf *~
