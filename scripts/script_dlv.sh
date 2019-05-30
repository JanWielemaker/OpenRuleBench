if [ "$#" -lt "1" ]; then
    echo "usage:   `basename $0` command" >&2
    echo "example: `basename $0` sleep 3 || echo timeout" >&2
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
	echo 'computing cputime: timeout'
	echo 'computing walltime: timeout'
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
sleep $timeout&		#start the timeout
"$@"			#start the job
