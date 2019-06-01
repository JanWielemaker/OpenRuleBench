scriptDir='../../..'

rm -f result.txt
$scriptDir/scripts/script.sh result.txt swipl -g "[join2],test,halt."
