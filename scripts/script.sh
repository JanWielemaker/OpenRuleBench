export PATH=:/usr/lib/jvm/java-6-sun/bin:$PATH

if [ "$#" -lt "2" ]; then
    echo "usage:   `basename $0` result_file command" >&2
    echo "example: `basename $0` temp_file sleep 3 || echo timeout" >&2
    exit 1
fi

cleanup()
{
    #Kill sleep $timeout if running
    #In this case, there is nothing to clean up
    kill %1

    #kill monitored job if running
    #write timeout
    if kill %2; then
	echo 'computing cputime: timeout' >> $result_file
	echo 'computing walltime: timeout' >> $result_file
    fi

    exit 0
}

# default timeout limit
timeout_default=1800

# timeout, this will be used during testing
timeout=0

if [ "xyz$TIMEOUT" = "xyz" ]; then
    timeout=$timeout_default
    echo "TIMEOUT is not setup, using default value $timeout (seconds)"
elif [ "$TIMEOUT" -gt "0" ]; then
    timeout=$TIMEOUT
    echo "TIMEOUT limit is set to $timeout"
else
    timeout=$timeout_default
    echo "TIMEOUT is not positive integer, using default value $timeout (seconds)"
fi

set -m			#enable job control
trap "cleanup" CHLD	#cleanup after timeout or command
result_file=$1 && shift	#result file name
sleep $timeout&		#start the timeout
"$@"			#start the job
