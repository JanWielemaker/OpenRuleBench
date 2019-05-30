if [ $# -eq 1 ]; then
    time /usr/share/DLV/dlv -silent -stats $@ > /dev/null
else
    time /usr/share/DLV/dlv -silent -stats -FC $@ > /dev/null
fi
