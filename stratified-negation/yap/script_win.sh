TESTFILES='../data/win_upper*_yap.pl'
scriptDir='../../scripts/'

# generate datafiles
for i in $TESTFILES; do
    if [ -e $i ]; then
	break
    else
	(cd ../data; make syslist=yap; cd ../yap)
    fi
done

rm -f ./win_result.txt
for i in $TESTFILES; do
    $scriptDir/script.sh win_result.txt yap -L win.pl -- $i
done
