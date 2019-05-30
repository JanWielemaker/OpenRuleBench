#!/bin/bash

# unzip data files for mondial and dblp tests
if [ ! -e 'mondial.data' ]
then
	echo "unziping mondial datafile ..."
	tar -zxvf mondial_data.tgz
fi  

if [ ! -e 'dblp.data' ]
then
	echo "unziping mondial datafile ..."
	tar -zxvf dblp_data.tgz
fi  

# generate datafiles for systems 
if [ $# -eq 0 ]; then
    echo "error in parsing data generation command: no system is given"
else
    while test $# -gt 0
    do
	python join.py $1
	shift
    done
fi
