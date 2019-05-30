#!/bin/sh

#
# Tool for performance benchmarks
# Usage: benchmark <filename>
#

# -verbose:gc -XX:+PrintCompilation
JAVA_OPTS='-Xmx'$XMX' -XX:+DisableExplicitGC -DisOb52Output=true -Dbenchmark.timeout=3600 -Xcomp -Dorg.eclipse.equinox.http.jetty.http.enabled=false -Dosgi.configuration.area.readOnly=false'
export JAVA_OPTS
echo JAVA_OPTS = $JAVA_OPTS

# PARENT_PROCESS: Used on really big servers, to control number of cpu's used during benchmark
# PARENT_PROCESS='numactl --physcpubind=0-59 --cpunodebind=0-15 --localalloc'
# export PARENT_PROCESS

dir=`dirname "$0"`

"$dir/starter.sh" -tool benchmark "$@"
