source ../../sysconf/system.setup

rm raw_results.txt
../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testSameSynset,told,halt."
cat raw_results.txt >results.txt
../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testAllGlosses,told,halt."
cat raw_results.txt >>results.txt
../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testAllDirectHypernyms,told,halt."
cat raw_results.txt >>results.txt
../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testAllHypernyms,told,halt."
cat raw_results.txt >>results.txt
../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testAllDirectHyponyms,told,halt."
cat raw_results.txt >>results.txt
../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testAllHyponyms,told,halt."
cat raw_results.txt >>results.txt
../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testAllDirectMeronyms,told,halt."
cat raw_results.txt >>results.txt
../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testAllMeronyms,told,halt."
cat raw_results.txt >>results.txt
../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testAllDirectHolonyms,told,halt."
cat raw_results.txt >>results.txt
../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testAllHolonyms,told,halt."
cat raw_results.txt >>results.txt
../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testAllDirectTroponyms,told,halt."
cat raw_results.txt >>results.txt
../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testAllTroponyms,told,halt."
cat raw_results.txt >>results.txt
../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testAllDirectAdjectiveClusters,told,halt."
cat raw_results.txt >>results.txt
../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testAllAdjectiveClusters,told,halt."
cat raw_results.txt >>results.txt
../../scripts/script.sh raw_results.txt swipl -g "[interfaceWN],tell('raw_results.txt'),testAllAntonyms,told,halt."
cat raw_results.txt >>results.txt
rm -rf *~ *.xwam

