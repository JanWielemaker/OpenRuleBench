TESTFILES='../data/tc_d*_parsize*_xsb_*.P'
scriptDir='../../scripts/'

# generate datafiles
for i in $TESTFILES; do
    if [ -e $i ]; then
	break
    else
	(cd ../data; make syslist=xsb; cd ../xsb)
    fi
done

# both args are free
rm -f tc_result.txt
for i in $TESTFILES; do
    $scriptDir/script.sh tc_result.txt swipl -g "[tc], test('$i'),halt."
done

# free-bound
rm -f tc_bf_result.txt
for i in $TESTFILES; do
    $scriptDir/script.sh tc_bf_result.txt swipl -g "[tc_bf], test('$i'),halt."
done

# bound-free
rm -f tc_fb_result.txt
for i in $TESTFILES; do
    $scriptDir/script.sh tc_fb_result.txt swipl -g "[tc_fb], test('$i'),halt."
done
