# all the tested systems
ALLSYS='cyc dlv drools iris jena jess ontoBroker owlim prova swi xsb yap'
# systems to run if there is no --systems
DEFSYS='swi xsb'

# all the tests
#ALLTEST='compound-terms database-updates indexing large-joins lubm
#	 nonstratified-negation recursion stratified-negation wordnet'
ALLTEST='compound-terms indexing large-joins
	 nonstratified-negation recursion stratified-negation wordnet'

# flags for processing command line arguments
sys_state=0     # 0: waiting for --systems
                # 1: waiting for one system
                # 2: done for --systems
test_state=0    # 0: waiting for --programs
                # 1: waiting for one program
                # 2: done for --programs

# collect command line arguments
systems=''
tests=''

# usage
usage()
{
    echo "usage:"
    echo "bash ./test.sh --systems <system-list> --tests <test-list>"
    echo "a) <system-list> : the list of system to be tested. "
    echo "   default value is:" $DEFSYS"."
    echo "   systems must be in this list:" $ALLSYS"."
    echo "b) <test-list>: the list of tests to be run."
    echo "   default values is:" $ALLTEST"."
    echo "   tests must be in this list."
    echo "c) one example:"
    echo "   bash ./test.sh --systems xsb yap --tests large-joins recursion"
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
        echo "error in parsing command: system '"$1"' is unknown."
        usage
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
        echo "error in parsing command: test '"$1"' is unknown."
        usage
    fi
    return
}

# collect systems and tests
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
                echo 'error in parsing command: duplicate specification of --systems'
                usage
            fi;;
        --tests)
            if [ $test_state -eq 0 ]; then
                test_state=1
                if [ $sys_state -eq 1 ]; then	# --systems is processed
                    sys_state=2
                fi
            else
                echo 'error in parsing comand: duplicate specification of --tests'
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
    systems=$DEFSYS
fi
if [ ${#tests} -eq 0 ]; then
    tests=$ALLTEST
fi

# setup the system parameters for the systems
source ./sysconf/system.setup

# write summary information
echo '--------------------------------------------------------------------------------'
echo 'running tests for the following systems and tests:'
echo 'systems:' $systems
echo 'tests  :' $tests
echo '--------------------------------------------------------------------------------'
echo ''

# run the tests
for i in $tests; do
    echo '--------------------------------------------------------------------------------'
    echo "running test: $i, for systems: $systems ..."
    # for each test, run all systems
    (cd $i; bash test.sh --systems $systems)
    echo '--------------------------------------------------------------------------------'
    echo ''
done

echo 'all tests are finished, cheers ^-^'
