TESTFILES='../data/tc_d*_parsize*_yap_*.pl'
scriptDir='../../scripts'

# generate datafiles
for i in $TESTFILES; do
    if [ -e $i ]; then
	break
    else
	(cd ../data; make syslist=yap; cd ../yap)
    fi
done

# free-free
rm -f ./tc_result.txt
for i in $TESTFILES; do
    $scriptDir/script.sh tc_result.txt yap -L tc.pl -- $i
done

# bound-free
rm -f ./tc_bf_result.txt
for i in $TESTFILES; do
    $scriptDir/script.sh tc_bf_result.txt yap -L tc_bf.pl -- $i
done

# free-bound
rm -f ./tc_fb_result.txt
for i in $TESTFILES; do
    $scriptDir/script.sh tc_fb_result.txt yap -L tc_fb.pl -- $i
done
