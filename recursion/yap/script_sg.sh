TESTFILES='../data/sg_d*_parsize*_sibsize*_yap_*.pl'
scriptDir='../../scripts/'

# generate datafiles
for i in $TESTFILES; do
    if [ -e $i ]; then
	break
    else
	(cd ../data; make syslist=yap; cd ../yap)
    fi
done

# free-free
rm -f ./sg_result.txt
for i in $TESTFILES; do
    $scriptDir/script.sh sg_result.txt yap -L sg.pl -- $i
done

# bound-free
rm -f ./sg_bf_result.txt
for i in $TESTFILES; do
    $scriptDir/script.sh sg_bf_result.txt yap -L sg_bf.pl -- $i
done

# free-bound
rm -f ./sg_fb_result.txt
for i in $TESTFILES; do
    $scriptDir/script.sh sg_fb_result.txt yap -L sg_fb.pl -- $i
done
