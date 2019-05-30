while [ $# -gt 0 ]
do
    case $1 in
	tc) echo 'running script_tc.sh'
	    bash script_tc.sh;;
	sg) echo 'running script_sg.sh'
	    bash script_sg.sh;;
	wine) echo 'running script_wine.sh'
	    bash script_wine.sh;;
	*)  echo "error: unkown test '"$1"'"
	    exit 1;;
    esac
    shift
done