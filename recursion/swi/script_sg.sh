TESTFILES='../data/sg_d*_parsize*_sibsize*_xsb_*.P'
scriptDir='../../scripts/'

# generate datafiles
for i in $TESTFILES; do
    if [ -e $i ]; then
	break
    else
	(cd ../data; make syslist=xsb; cd ../xsb)
    fi
done

# free-free
rm -f sg_result.txt
for i in $TESTFILES; do
    $scriptDir/script.sh sg_result.txt swipl -g "[sg], test('$i'),halt."
done

# bound-free
rm -f sg_bf_result.txt
for i in $TESTFILES; do
    $scriptDir/script.sh sg_bf_result.txt swipl -g "[sg_bf], test('$i'),halt."
done

# free-bound
rm -f sg_fb_result.txt
for i in $TESTFILES; do
    $scriptDir/script.sh sg_fb_result.txt swipl -g "[sg_fb], test('$i'),halt."
done
