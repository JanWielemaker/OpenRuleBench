LENGTHS='16 17 18 19 20'

rm -f bitrev_result.txt

for i in $LENGTHS; do
    ../../scripts/script.sh bitrev_result.txt yap -L bitrev.pl -- $i
done
