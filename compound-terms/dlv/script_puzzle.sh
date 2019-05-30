STEPS='step*.dlv'
scriptDir='../../scripts'

result_file=puzzle_result.txt
rm -f $result_file
exec &> $result_file
for i in $STEPS; do
    step_num=${i/step/}
    step_num2=${step_num/.dlv/}
    echo 'steps:' $step_num2
    $scriptDir/script_dlv.sh ./script_aux_puzzle.sh $i puzzle16.dlv
done