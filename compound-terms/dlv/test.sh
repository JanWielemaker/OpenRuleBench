while [ $# -gt 0 ]
do
    case $1 in
	bitrev) echo 'bitrev is not tested for dlv...';;
	puzzle) echo 'running test: 16 puzzle ...'
	    bash script_puzzle.sh
	    python result_convert.py puzzle;;
	queens) echo 'running test: n-queens ...'
	    bash script_queens.sh
	    python result_convert.py queens;;
	*)  echo "error: unkown test '"$1"'"
	    exit 1;;
    esac
    shift
done