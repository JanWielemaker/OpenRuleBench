#!/bin/bash

if [ ! -e 'dblp.data' ]
then
	tar -zxvf ../../data/dblp_data.tgz
fi  

cat dblp_test.obl > dblp.obl
cat dblp.data >> dblp.obl

rm -f dblp.xml_results.txt

../../../scripts/script.sh dblp.xml_results.txt benchmark.sh dblp.xml

python result_convert.py

