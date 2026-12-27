ALLSYS='cyc dlv drools iris jena jess ontoBroker owlim prova xsb yap swi'

# flags for processing command line arguments
sys_state=0	# 0: waiting for --systems
		# 1: waiting for one system
		# 2: done for --systems
# collect command line arguments
systems=''
tests=''

# usage
usage()
{
    echo "usage:"
    echo "bash ./test.sh --systems <system-list>"
    echo " <system-list> : the list of system to be tested. "
    echo "   default value is:" $ALLSYS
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
	#usage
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
	    else
		echo 'error in parsing command: duplicate specification of --systems'
		usage
	    fi;;
	*)
	    if [ $sys_state -eq 1 ]; then
		process_system $1
	    else
		usage
	    fi;;
    esac
    shift
done

cd ./data/
if [ ! -e 'wn_s.pl' ]
then
	tar -zxvf data.tgz
fi
cd ..

# test whether systems should use default values
if [ ${#systems} -eq 0 ]; then
    if [ $sys_state -ne 0 ]; then
	echo "none of the given systems is available for this test"
	exit 1
    fi
    systems=$ALLSYS
fi

source ../sysconf/system.setup

echo '--------------------------------------------------------------------------------'
echo 'running wordnet tests for the following systems:'
echo 'systems:' $systems
echo '--------------------------------------------------------------------------------'
echo ''

cd ./data/
if [ ! -e 'wn_s.pl' ]
then
	tar -zxvf data.tgz
fi
cd ..

# run the tests for the systems
for i in $systems; do
    echo '--------------------------------------------------------------------------------'
    echo "running wordnet tests for system $i ..."
    (cd $i; bash test.sh)
    echo '--------------------------------------------------------------------------------'
    echo ''
done

# collect results
echo '--------------------------------------------------------------------------------'
echo 'collecting results in result_wordnet.tex'
echo 'please generate the result_wordnet.pdf file with make pdf'
if
    python result_collect.py
then
    echo "please check result_wordnet.tex for results"
else
    echo "error encountered while collecting results"
fi
echo '--------------------------------------------------------------------------------'
echo ''
