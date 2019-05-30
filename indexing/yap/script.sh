TESTFILES='../data/upper*_pattern*_yap.pl'

(cd ../data; make syslist=yap; cd ../yap)

rm -f ./result.txt
for i in $TESTFILES; do
    echo '===================='$i'===================='
    ../../scripts/script.sh result.txt yap -L test.pl -- $i
done
