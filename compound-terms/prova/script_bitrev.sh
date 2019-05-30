TESTVALUES='16 17 18 19 20'

rm -f bitrev_result_raw.txt

for i in $TESTVALUES; do
    echo steps: ${i} >> bitrev_result_raw.txt
    #../../scripts/script.sh bitrev_result_raw.txt prova bitrev_${i}steps.prova >> bitrev_result_raw.txt
    # The current version of Prova doesn't terminate
done

#python result_convert_bitrev.py
