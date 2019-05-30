while [ $# -gt 0 ]
do
    case $1 in
	bitrev) echo 'running test: bitrev ...'
	    bash script_bitrev.sh;;
	puzzle) echo 'running test: 16 puzzle ...'
	    bash script_puzzle.sh;;
	queens) echo 'running test: n-queens ...'
	    bash script_queens.sh;;
	*)  echo "Error: unkown test '"$1"'"
	    exit 1;;
    esac
    shift
done