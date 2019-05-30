TESTVALUES='16 17 18 19 20'

rm -f bitrev_result.txt
for i in $TESTVALUES; do
    ../../scripts/script.sh bitrev_result.txt xsb -e "[bitrev],done($i),halt."
done
