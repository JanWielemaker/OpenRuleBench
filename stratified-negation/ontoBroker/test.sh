cd ../data
make syslist=ontoBroker
cd ../ontoBroker

while [ $# -gt 0 ]
do
    case $1 in
	win) echo 'running script_win.sh'
	    bash script_win.sh;;
	sg) echo 'calling script_sg.sh'
	    bash script_sg.sh;;
	*)  echo "error: unkown test '"$1"'"
	    exit 1;;
    esac
    shift
done

python result_convert.py
