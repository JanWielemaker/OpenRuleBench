ALLSYS='cyc dlv drools jena jess ontoBroker owlim prova swi xsb yap'
ALLTEST='dblp join1 join2 mondial'

# flags for processing command line arguments
sys_state=0	# 0: waiting for --systems
		# 1: waiting for one system
		# 2: done for --systems
test_state=0	# 0: waiting for --programs
		# 1: waiting for one program
		# 2: done for --programs

# collect command line arguments
systems=''
tests=''

# usage
usage()
{
    echo "usage:"
    echo "./test.sh --systems <system-list> --tests <test-list>"
    echo "a) <system-list> : the list of system to be tested. "
    echo "   default value is:" $ALLSYS"."
    echo "   systems must be in this list."
    echo "b) <test-list>: the list of tests to be run."
    echo "   default values is:" $ALLTEST"."
    echo "   tests must be in this list."
    echo "c) one example: "
    echo "   bash ./test.sh --systems xsb yap --tests join1 dblp"
    exit 1
}

# collect one system from command line
process_system()
{
    success=0
    for i in $ALLSYS; do
	if [ $i = $1 ]; then
	    systems=$systems" "$1
	    success=1
	    break
	fi
    done

    if [ $success -eq 0 ]; then
	echo "error in parsing command: system '"$1"' is unknown"
	usage
	#exit 1
    fi
    return
}

# collect one test from command line
process_test()
{
    success=0
    for i in $ALLTEST; do
	if [ $i = $1 ]; then
	    tests=$tests" "$1
	    success=1
	    break
	fi
    done

    if [ $success -eq 0 ]; then
	echo "error in parsing command: test '"$1"' is unknown"
	usage
	#exit 1
    fi
    return
}

while test $# -gt 0
do
    case $1 in
	--systems)
	    if [ $sys_state -eq 0 ]; then
		sys_state=1
		if [ $test_state -eq 1 ]; then	# --tests is processed
		    test_state=2
		fi
	    else
		echo 'error in parsing command line: duplicate specification of --systems'
		usage
	    fi;;
	--tests) 
	    if [ $test_state -eq 0 ]; then
		test_state=1
		if [ $sys_state -eq 1 ]; then	# --programs is processed
		    sys_state=2
		fi
	    else
		echo 'error in parsing command line: duplicate specification of --programs'
		usage
	    fi;;
	*)
	    if [ $sys_state -eq 1 ]; then
		process_system $1
	    elif [ $test_state -eq 1 ]; then
		process_test $1
	    else
		usage
	    fi;;
    esac
    shift
done

# test whether systems and tests should use default values
if [ ${#systems} -eq 0 ]; then
    if [ $sys_state -ne 0 ]; then
	echo "none of the given systems is available for this test"
	exit 1
    fi
    systems=$ALLSYS
fi
if [ ${#tests} -eq 0 ]; then
    if [ $test_state -ne 0 ]; then
	echo "none of the given tests is available for this test"
	exit 1
    fi
    tests=$ALLTEST
fi

echo '--------------------------------------------------------------------------------'
echo 'running large-joins tests for the following systems and tests:'
echo 'systems:' $systems
echo 'tests  :' $tests
echo '--------------------------------------------------------------------------------'
echo ''

# run the tests for the systems
for i in $systems; do
    echo '--------------------------------------------------------------------------------'
    echo "running large-joins tests: $tests, for system: $i ..."
    (cd $i; bash test.sh $tests)
    echo '--------------------------------------------------------------------------------'
    echo ''
done

# collect results and generate .pdf file
echo '--------------------------------------------------------------------------------'
echo "collecting results and generating result_large_joins.pdf"
if
    python result_collect.py
    latex result_large_joins.tex
    dvipdf result_large_joins.dvi
then
    echo "please check result_large_joins.pdf for results"
else
        echo "error encountered while collecting results"
fi
echo '--------------------------------------------------------------------------------'
echo ''
