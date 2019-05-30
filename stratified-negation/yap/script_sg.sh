TESTFILES='../data/sg_d*_parsize*_sibsize*_yap.pl'
scriptDir='../../scripts/'

# generate datafiles
for i in $TESTFILES; do
    if [ -e $i ]; then
	break
    else
	(cd ../data; make syslist=yap; cd ../yap)
    fi
done

rm -f ./sg_result.txt
for i in $TESTFILES; do
    $scriptDir/script.sh sg_result.txt yap -L sg.pl -- $i
done
