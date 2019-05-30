if [ ! -e 'mondial_data.iris' ]
then
    echo 'Generating the Mondial data in Iris format'
    tar -zxvf ../../data/mondial_data.tgz
    yap -L data_convert.pl
fi

cp mondial_data.iris mondial_test.iris
cat mondial_program.iris >> mondial_test.iris

rm -f raw_result.txt

echo 'Starting Iris test for Mondial'
../../../scripts/script.sh raw_result.txt java -Xmx1024m org.deri.iris.demo.Demo program-file=mondial_test.iris >> raw_result.txt

python result_convert.py

rm mondial_test.iris
