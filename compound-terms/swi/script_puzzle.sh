STEPS='14 16 18 20 22'

rm -f puzzle_result.txt
for i in $STEPS; do
    ../../scripts/script.sh puzzle_result.txt swipl -g "[puzzle16],done($i),halt."
done