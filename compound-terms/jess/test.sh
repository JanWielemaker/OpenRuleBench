while [ $# -gt 0 ]
do
    case $1 in
	bitrev) echo 'running test: bitrev ...'
	    bash script_bitrev.sh;;
	puzzle) echo '16 puzzle is not tested for jess ...';;
	queens) echo 'n-queens is not tested for jess ...';;
	*)  echo "Error: unkown test '"$1"'"
	    exit 1;;
    esac
    shift
done