source ../../sysconf/system.setup
rm -rf raw_results.txt

../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testSameSynset,told,halt."
cat raw_results.txt >results.txt

../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testAllGlosses,told,halt."
cat raw_results.txt >>results.txt

../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testAllDirectHypernyms,told,halt."
cat raw_results.txt >>results.txt

echo "testAllHypernyms" >>results.txt
echo "loading time:" >>results.txt
echo "N/A" >>results.txt
echo "computing time:" >>results.txt
echo "N/A" >>results.txt
echo "" >>results.txt

../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testAllDirectHyponyms,told,halt."
cat raw_results.txt >>results.txt

echo "testAllHyponyms" >>results.txt
echo "loading time:" >>results.txt
echo "N/A" >>results.txt
echo "computing time:" >>results.txt
echo "N/A" >>results.txt

../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testAllDirectMeronyms,told,halt."
cat raw_results.txt >>results.txt

echo "testAllMeronyms" >>results.txt
echo "loading time:" >>results.txt
echo "N/A" >>results.txt
echo "computing time:" >>results.txt
echo "N/A" >>results.txt

../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testAllDirectHolonyms,told,halt."
cat raw_results.txt >>results.txt

echo "testAllHolonyms" >>results.txt
echo "loading time:" >>results.txt
echo "N/A" >>results.txt
echo "computing time:" >>results.txt
echo "N/A" >>results.txt

../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testAllDirectTroponyms,told,halt."
cat raw_results.txt >>results.txt

echo "testAllTroponyms" >>results.txt
echo "loading time:" >>results.txt
echo "N/A" >>results.txt
echo "computing time:" >>results.txt
echo "N/A" >>results.txt

../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testAllDirectAdjectiveClusters,told,halt."
cat raw_results.txt >>results.txt

echo "testAllAdjectiveClusters" >>results.txt
echo "loading time:" >>results.txt
echo "N/A" >>results.txt
echo "computing time:" >>results.txt
echo "N/A" >>results.txt

../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testAllAntonyms,told,halt."
cat raw_results.txt >>results.txt

rm -rf *~
