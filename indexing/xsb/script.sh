TESTFILES='../data/upper*_pattern*_xsb.P'

(cd ../data; make syslist=xsb; cd ../xsb)

rm -f result.txt
for i in $TESTFILES; do
    echo '===================='$i'===================='
    ../../scripts/script.sh result.txt xsb -g "none" -e "[test],test('$i'),halt."
done
