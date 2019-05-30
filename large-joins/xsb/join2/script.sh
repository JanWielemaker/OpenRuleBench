scriptDir='../../..'

rm -f result.txt
$scriptDir/scripts/script.sh result.txt xsb -e "[join2],test,halt."
