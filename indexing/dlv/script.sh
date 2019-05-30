TESTFILES='../data/upper*_pattern*_dlv.dlv'

(cd ../data; make syslist=dlv; cd ../dlv)

rm -f result.txt
exec &> result.txt

for i in $TESTFILES ; do 
    echo $i
    echo 'inserting'
    ../../scripts/script_dlv.sh ./script_aux.sh $i
    echo 'selecting'
    ../../scripts/script_dlv.sh ./script_aux.sh $i test.dlv
done 

python result_convert.py