TESTVALUES='16 17 18 19 20'

rm -f bitrev_result.txt
for i in $TESTVALUES; do
    ../../scripts/script.sh bitrev_result.txt swipl -g "['bitrev.pl'],done($i),halt."
done
