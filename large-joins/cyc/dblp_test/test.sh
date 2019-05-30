if [ ! -e 'dblp_data.cyc' ]
then
    echo 'Generating the Dblp data in Iris format'
    tar -zxvf ../../data/dblp_data.tgz
    yap -g '[generatorDBLP],halt.'
fi

../../../scripts/script.sh raw_results.txt run-cyc.sh < init_cyc.cyc >> raw_results.txt

python result_convert.py raw_results.txt results.txt
