TESTQUEENS='8 10 12 14 16'

rm -f queens_result_raw.txt

for i in $TESTQUEENS; do
    echo queens: ${i} >> queens_result_raw.txt    
    #../../scripts/script.sh queens_result_raw.txt prova queens_${i}.prova >> queens_result_raw.txt
    # The current version of Prova doesn't terminate
done

#python result_convert_queens.py

