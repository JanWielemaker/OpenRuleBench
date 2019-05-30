result_file=ontobroker_result_time.txt

make all

benchmark.sh 10_univs_query1.xml
benchmark.sh 10_univs_query2.xml 
benchmark.sh 10_univs_query9.xml 

rm -f $result_file

cat 10_univs_query1.xml_results.txt >> $result_file
cat 10_univs_query2.xml_results.txt >> $result_file
cat 10_univs_query9.xml_results.txt >> $result_file

benchmark.sh 50_univs_query1.xml 
benchmark.sh 50_univs_query2.xml
benchmark.sh 50_univs_query9.xml 

cat 50_univs_query1.xml_results.txt >> $result_file
cat 50_univs_query2.xml_results.txt >> $result_file
cat 50_univs_query9.xml_results.txt >> $result_file

python result_convert.py
