TESTFILES='database_updates_swi_*.pl'

for i in $TESTFILES; do
	echo '===================='$i'===================='
	swipl -g "[test], test('$i'), halt."
done
