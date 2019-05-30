TESTFILES='../data/upper*_pattern*_swi.pl'

(cd ../data; make syslist=swi; cd ../swi)

rm -f result.txt
for i in $TESTFILES; do
    echo '===================='$i'===================='
    ../../scripts/script.sh result.txt swipl -g "['test.pl'],test('$i'),halt."
done
