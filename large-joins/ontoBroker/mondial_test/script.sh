#!/bin/bash

cd ../../data

if [ ! -e 'mondial.data' ]
then
	tar -zxvf mondial_data.tgz
fi  

cd ../ontoBroker/mondial_test

cat mondial_program.obl > mondial.obl
cat ../../data/mondial.data >> mondial.obl

../../../scripts/script.sh mondial.xml_results.txt benchmark.sh mondial.xml

python result_convert.py

