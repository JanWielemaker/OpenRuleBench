source ../../../sysconf/system.setup

TESTFILES='../../data/d*_relsize*_jess_cyc.jess'
scriptDir='../../../scripts'

# generate datafiles
for i in $TESTFILES; do
    if [ -e $i ]; then
	break
    else
	(cd ../../data/; make syslist=jess; cd ../jess/join1)
    fi
done

createFile()
{
echo '(open "'$result_file'" output' 'a)' >> temp.clp
echo '(reset)' >> temp.clp
# loading
echo '(bind ?tmx (call java.lang.management.ManagementFactory getThreadMXBean))' >> temp.clp
echo '(deffunction cputime () (return (* (?tmx getCurrentThreadCpuTime) 1E-9)))' >> temp.clp
echo '(bind ?starttime_wall (time))' >> temp.clp
echo '(bind ?starttime_cpu (cputime))' >> temp.clp
echo '(load-facts' '"'$i'")' >> temp.clp
echo '(bind ?endtime_cpu (cputime))' >> temp.clp
echo '(bind ?endtime_wall (time))' >> temp.clp
echo '(bind ?walltime (- ?endtime_wall ?starttime_wall))' >> temp.clp
echo '(bind ?cputime (- ?endtime_cpu ?starttime_cpu))' >> temp.clp
echo '(printout output "loading cputime: " ?cputime crlf)' >> temp.clp
echo '(printout output "loading walltime: " ?walltime crlf)' >> temp.clp
# computing
echo '(bind ?starttime_wall (time))' >> temp.clp
echo '(bind ?starttime_cpu (cputime))' >> temp.clp
echo '(run)' >> temp.clp
echo '(bind ?query_result (run-query* query))' >> temp.clp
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

result_file=join_duplicate_result.txt
rm -f ./$result_file
for i in $TESTFILES; do
    echo $i >> $result_file

    # do the test for b2
    echo 'b2' >> $result_file
    # write template into tempfile
    cat join_template.raw >> temp.clp
    # write translated rules into temp2.clp and temp.clp
    python join_convert.py join_b2_duplicate.raw temp2.clp
    cat temp2.clp >> temp.clp
    # write quereis into temp.clp
    echo '(defquery query' >> temp.clp
    echo '    (b2 (slot0 ?slot0) (slot1 ?slot1))' >> temp.clp
    echo ')' >> temp.clp
    createFile $i
    #cat ./temp.clp
    $scriptDir/script.sh $result_file jess ./temp.clp
    rm temp.clp temp2.clp

    # do the test for b1
    echo 'b1' >> $result_file
    # write template into tempfile
    cat join_template.raw >> temp.clp
    # write translated rules into temp2.clp and temp.clp
    python join_convert.py join_b1_duplicate.raw temp2.clp
    cat temp2.clp >> temp.clp
    echo '(defquery query' >> temp.clp
    echo '    (b1 (slot0 ?slot0) (slot1 ?slot1))' >> temp.clp
    echo ')' >> temp.clp
    createFile $i
    #cat ./temp.clp
    $scriptDir/script.sh $result_file jess ./temp.clp
    rm temp.clp temp2.clp

    # do the test for a
    echo 'a' >> $result_file
    # write template into tempfile
    cat join_template.raw >> temp.clp
    # write translated rules into temp2.clp and temp.clp
    python join_convert.py join_a_duplicate.raw temp2.clp
    cat temp2.clp >> temp.clp
    echo '(defquery query' >> temp.clp
    echo '    (a (slot0 ?slot0) (slot1 ?slot1))' >> temp.clp
    echo ')' >> temp.clp
    createFile $i
    #cat ./temp.clp
    $scriptDir/script.sh $result_file jess ./temp.clp
    rm temp.clp temp2.clp
    
    #echo 'end of processing:' $i
done
