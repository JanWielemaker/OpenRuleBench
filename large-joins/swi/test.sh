while [ $# -gt 0 ]
do
    case $1 in
	join1) echo 'running test: join1 ...'
	    ( cd join1
	      bash script_join.sh
	      bash script_join_duplicate.sh
	    )
	    ;;
	join2) echo 'running test: join2 ...'
	    ( cd join2
	      bash script.sh
	    )
	    ;;
	dblp) echo 'running test: dblp ...'
	    ( cd dblp_test
	      bash script.sh
	    )
	    ;;
	mondial) echo 'running test: mondial ...'
	    ( cd mondial_test
	      bash script.sh
	    )
	    ;;
	*)  echo "error: unkown test '"$1"'"
	    exit 1;;
    esac
    shift
done
