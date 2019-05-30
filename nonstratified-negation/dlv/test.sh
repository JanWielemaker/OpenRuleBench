while [ $# -gt 0 ]
do
    case $1 in
	win) echo 'running script_win.sh'
	    bash script_win.sh;;
	ms) echo 'running script_ms.sh'
	    bash script_ms.sh;;
	*)  echo "error: unkown test '"$1"'"
	    exit 1;;
    esac
    shift
done