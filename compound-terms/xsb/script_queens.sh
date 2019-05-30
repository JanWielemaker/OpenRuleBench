TESTQUEENS='8 10 12 14 16'
scriptDir='../../scripts/'

rm -f queens_result.txt
for i in $TESTQUEENS; do
    $scriptDir/script.sh queens_result.txt xsb -e "[queens],done($i),halt."
done
