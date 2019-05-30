while [ $# -gt 0 ]
do
    case $1 in
	join1) echo 'running test: join1 ...'
	    cd join1
	    bash script_join.sh
	    cd ..;;
	*)  echo "error: unkown test '"$1"'"
	    exit 1;;
    esac
    shift
done