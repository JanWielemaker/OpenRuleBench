while [ $# -gt 0 ]
do
    case $1 in
	join1) echo 'running test: join1 ...'
	    cd join1
	    bash script_join.sh
	    bash script_join_duplicate.sh
	    cd ..;;
	join2) echo 'running test: join2 ...'
	    cd join2
	    bash script.sh
	    cd ..;;
	dblp) echo 'running test: dblp ...'
	    cd dblp_test
	    bash script.sh
	    cd ..;;
	mondial) echo 'running test: mondial ...'
	    cd mondial_test
	    bash script.sh
	    cd ..;;
	*)  echo "error: unkown test '"$1"'"
	    exit 1;;
    esac
    shift
done
