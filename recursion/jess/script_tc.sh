TESTFILES='../data/tc_d*_parsize*_jess_*.jess'
scriptDir='../../scripts'

# generate datafiles
for i in $TESTFILES; do
    if [ -e $i ]; then
	break
    else
	(cd ../data; make syslist=jess; cd ../jess)
    fi
done

createFile()
{
cp tc.clp temp.clp
echo '(open "tc_result.txt" output' 'a)' >> temp.clp
echo '(printout output ' $1 'crlf)'>> temp.clp
echo '(reset)' >> temp.clp
echo '(load-facts' '"'$i'")' >> temp.clp
echo '(bind ?tmx (call java.lang.management.ManagementFactory getThreadMXBean))' >> temp.clp
echo '(deffunction cputime () (return (* (?tmx getCurrentThreadCpuTime) 1E-9)))' >> temp.clp
echo '(bind ?starttime_wall (time))' >> temp.clp
echo '(bind ?starttime_cpu (cputime))' >> temp.clp
echo '(run)' >> temp.clp
echo '(bind ?query_result (run-query* query-tc))' >> temp.clp
echo '(bind ?count 0)' >> temp.clp
echo '(while (?query_result next)' >> temp.clp
echo '    (++ ?count)' >> temp.clp
echo ')' >> temp.clp
echo '(printout output "solutions: " ?count crlf)' >> temp.clp
echo '(bind ?endtime_cpu (cputime))' >> temp.clp
echo '(bind ?endtime_wall (time))' >> temp.clp
echo '(bind ?walltime (- ?endtime_wall ?starttime_wall))' >> temp.clp
echo '(bind ?cputime (- ?endtime_cpu ?starttime_cpu))' >> temp.clp
echo '(printout output "computing cputime: " ?cputime crlf)' >> temp.clp
echo '(printout output "computing walltime: " ?walltime crlf)' >> temp.clp
echo '(close output)' >> temp.clp
#echo '(facts)' >> temp.clp
}

rm -f ./tc_result.txt
for i in $TESTFILES; do
    createFile $i
    $scriptDir/script.sh tc_result.txt jess ./temp.clp
    rm -f temp.clp
done
