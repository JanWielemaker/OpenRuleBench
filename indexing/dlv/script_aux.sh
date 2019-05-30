if [ $# -lt 2 ]
then
	time /usr/share/DLV/dlv -silent -stats $1 > /dev/null
else
	time /usr/share/DLV/dlv -silent -stats -FC $1 $2 > /dev/null
fi