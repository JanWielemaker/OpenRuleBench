make all

rm -rf preload
./script_1.sh
./script_2.sh
./script_9.sh
rm -f owlim_result_time.txt
cat owlim_query1_result.txt >> owlim_result_time.txt
cat owlim_query2_result.txt >> owlim_result_time.txt
cat owlim_query9_result.txt >> owlim_result_time.txt

rm -rf data_10_univs
rm -rf data_50_univs


