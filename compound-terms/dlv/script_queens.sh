exec &> queens_result.txt
TESTQUEENS='8 10 12 14 16'

scriptDir='../../scripts'

for i in $TESTQUEENS; do
    echo 'queens:' $i
    $scriptDir/script_dlv.sh ./script_aux_queens.sh $i queens.dlv
done
