TESTVALUES='16 17 18 19 20'

rm -f bitrev_result.txt
for i in $TESTVALUES; do
    ../../scripts/script.sh bitrev_result.txt swipl -O --stack_limit=4g -g "['bitrev.pl'],done($i),halt."
done
