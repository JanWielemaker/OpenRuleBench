STEPS='14 16 18 20 22'

rm -f puzzle_result_raw.txt

for i in $STEPS; do
    echo steps: ${i} >> puzzle_result_raw.txt
    #../../scripts/script.sh puzzle_result.txt prova puzzle16_${i}steps.prova  >> puzzle_result_raw.txt
    # The current version of Prova doesn't terminate
done

#python result_convert_puzzle.py
