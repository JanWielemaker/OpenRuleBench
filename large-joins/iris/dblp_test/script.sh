if [ ! -e 'dblp_data.iris' ]
then
    echo 'Generating the DBLP data in Iris format'
    tar -zxvf ../../data/dblp_data.tgz
    yap -L data_convert.pl
fi

cp dblp_data.iris dblp_test.iris
cat dblp_program.iris >> dblp_test.iris

rm -f raw_result.txt

echo 'Starting Iris test for DBLP'
../../../scripts/script.sh raw_result.txt java -Xmx1024m org.deri.iris.demo.Demo program-file=dblp_test.iris >> raw_result.txt

python result_convert.py

rm dblp_test.iris
