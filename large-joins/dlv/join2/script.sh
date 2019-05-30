scriptDir='../../../scripts'
result_file=result.txt

rm -f $result_file
exec &> $result_file
$scriptDir/script_dlv.sh ./script_aux.sh join2.dlv
python result_convert.py $result_file
