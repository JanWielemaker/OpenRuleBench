echo 'Compound-terms suite, OntoBroker tests'
while [ $# -gt 0 ]
do
    case $1 in
	puzzle) echo 'running test: 16 puzzle ...'
	    bash ./script_puzzle.sh;;
	*)  echo "Unkown test '"$1"', OntoBroker supports only the puzzle16 test in this set. OntoBroker does not support the bitrev and N queens tests."
    esac
    shift
done

