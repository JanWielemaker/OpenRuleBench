TESTFILES='database_updates_xsb_*.P'

for i in $TESTFILES; do
	echo '===================='$i'===================='
	xsb -e "[test], test('$i'), halt."
done
