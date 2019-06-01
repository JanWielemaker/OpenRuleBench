TESTQUEENS='8 10 12 14 16'
scriptDir='../../scripts/'

rm -f queens_result.txt
for i in $TESTQUEENS; do
    $scriptDir/script.sh queens_result.txt swipl -O -g "[queens],done($i),halt."
done
