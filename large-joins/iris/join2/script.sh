../../../scripts/script.sh raw_result.txt java -Xmx1024m org.deri.iris.demo.Demo program-file=join2.iris > raw_result.txt

python result_convert.py result.txt
