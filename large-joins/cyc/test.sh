while [ $# -gt 0 ]
do
    case $1 in
	dblp) echo 'running test: dblp ...'
	    cd dblp_test
	    bash test.sh
	    cd ..;;
	mondial) echo 'running test: mondial ...'
	    cd mondial_test
	    bash test.sh
	    cd ..;;
	*)  echo "error: unkown test '"$1"'"
    esac
    shift
done