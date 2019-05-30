STEPS='14 16 18 20 22'

rm -f puzzle_result_raw.txt

for i in $STEPS; do
    echo puzzle16_${i}steps.xml_output >> puzzle_result_raw.txt ;
    echo '' > puzzle16_${i}steps.xml_results.txt ;
    ../../scripts/script.sh puzzle_result_raw.txt benchmark.sh puzzle16_${i}steps.xml
    cat puzzle16_${i}steps.xml_results.txt >> puzzle_result_raw.txt ;
done

python result_convert.py

