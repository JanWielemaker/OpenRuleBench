ALLSYS='dlv drools jena jess ontobroker owlim xsb yap swi'

# flags for processing command line arguments
sys_state=0	# 0: waiting for --systems
		# 1: waiting for one system
		# 2: done for --systems
# collect command line arguments
systems=''

# usage
usage()
{
    echo "usage:"
    echo "bash ./test.sh --systems <system-list> "
    echo "a) <system-list> : the list of systems to be tested. "
    echo "   default value is:" $ALLSYS
    echo "b) examples: "
    echo "   bash ./test.sh --systems xsb yap "
    exit 1
}

# collect one system from commandline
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

# test whether systems should use default values
if [ ${#systems} -eq 0 ]; then
    if [ $sys_state -ne 0 ]; then
	echo "none of the given systems is available for this test"
	exit 1
    fi
    systems=$ALLSYS
fi

echo '--------------------------------------------------------------------------------'
echo 'generating owl data for LUBM test'
echo '--------------------------------------------------------------------------------'
make data
echo ''

echo '--------------------------------------------------------------------------------'
echo 'running LUBM tests for the following systems:'
echo 'systems:' $systems
echo '--------------------------------------------------------------------------------'
echo ''

# run the tests for the systems
for i in $systems; do
    echo '--------------------------------------------------------------------------------'
    echo "running LUBM tests for system: $i ..."
    (cd $i; bash test.sh )
    echo '--------------------------------------------------------------------------------'
    echo ''
done

# collect results and generate .pdf file
echo '--------------------------------------------------------------------------------'
echo "collecting results and generating result_LUBM.pdf"
if
    python result_collect.py
    latex result_lubm.tex
    dvipdf result_lubm.dvi
then
    echo "please check result_lubm.pdf for results"
else
    echo "error encountered while collecting results"
fi
echo '--------------------------------------------------------------------------------'
echo ''
