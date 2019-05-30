while [ $# -gt 0 ]
do
    case $1 in
	join1) echo 'running test: join1 ...'
	    bash script_join.sh
	    bash script_join_duplicate.sh;;
	join2) echo 'join2 is not tested for owlim...';;
	dblp) echo 'dblp is not tested for owlim ...';;
	mondial) echo 'mondial is not tested for owlim...';;
	*)  echo "error: unkown test '"$1"'"
	    exit 1;;
    esac
    shift
done