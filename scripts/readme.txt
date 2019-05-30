The dir contains the various scripts used by the system.

1. script.sh
   args: <result_file> <command>
   It runs <command> for at most <time_limit>. If <command> finishes before timeout,
   it does nothing. Otherwise, it kills <command> process and write 'timeout' into
   <result_file>.

2. script_dlv.sh
   The same as script.sh, but specifically for DLV system.
