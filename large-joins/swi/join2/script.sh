scriptDir='../../..'

rm -rf result.txt
$scriptDir/scripts/script.sh result.txt swipl -g "['join2.pl'],halt."