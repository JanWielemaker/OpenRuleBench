if [ ! -e 'mondial_data.cyc' ]
then
    echo 'Generating the Mondial data in Iris format'
    tar -zxvf ../../data/mondial_data.tgz
    yap -L generatorMondial.pl
fi


../../../scripts/script.sh raw_results.txt run-cyc.sh < init_cyc.cyc >> raw_results.txt

python result_convert.py raw_results.txt results.txt
