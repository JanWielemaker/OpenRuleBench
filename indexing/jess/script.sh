createFile()
{
cp test.clp temp.clp
echo '(open "result.txt" output a)' >> temp.clp
echo '(printout output ' '"'$1'"' 'crlf)' >> temp.clp
echo '(reset)' >> temp.clp
echo '(bind ?tmx (call java.lang.management.ManagementFactory getThreadMXBean))' >> temp.clp
echo '(deffunction cputime () (return (* (?tmx getCurrentThreadCpuTime) 1E-9)))' >> temp.clp
echo '(bind ?starttime_wall (time))' >> temp.clp
echo '(bind ?starttime_cpu (cputime))' >> temp.clp
echo '(load-facts' '"'$i'")' >> temp.clp
echo '(bind ?endtime_cpu (cputime))' >> temp.clp
echo '(bind ?endtime_wall (time))' >> temp.clp
echo '(bind ?walltime (- ?endtime_wall ?starttime_wall))' >> temp.clp
echo '(bind ?cputime (- ?endtime_cpu ?starttime_cpu))' >> temp.clp
echo '(printout output "inserting cputime: " ?cputime crlf)' >> temp.clp
echo '(printout output "inserting walltime: " ?walltime crlf)' >> temp.clp

echo '(bind ?starttime_wall (time))' >> temp.clp
echo '(bind ?starttime_cpu (cputime))' >> temp.clp
echo '(bind ?result_facts (run-query* search_facts))' >> temp.clp
echo '(bind ?count 0)' >> temp.clp
echo '(while (?result_facts next)' >> temp.clp
echo '    (++ ?count)' >> temp.clp
echo ')' >> temp.clp
#echo '(printout output "solutions: " ?count crlf)' >> temp.clp
echo '(bind ?endtime_cpu (cputime))' >> temp.clp
echo '(bind ?endtime_wall (time))' >> temp.clp
echo '(bind ?walltime (- ?endtime_wall ?starttime_wall))' >> temp.clp
echo '(bind ?cputime (- ?endtime_cpu ?starttime_cpu))' >> temp.clp
echo '(printout output "selecting cputime: " ?cputime crlf)' >> temp.clp
echo '(printout output "selecting walltime: " ?walltime crlf)' >> temp.clp

echo '(bind ?starttime_wall (time))' >> temp.clp
echo '(bind ?starttime_cpu (cputime))' >> temp.clp
echo '(bind ?result_facts (run-query* search_facts))' >> temp.clp
echo '(while (?result_facts next)' >> temp.clp
echo '    (bind ?cur_fact_str (str-cat "(p " (?result_facts getString x) " " (?result_facts getString y) ")"))' >> temp.clp
echo '    (retract-string ?cur_fact_str)' >> temp.clp
echo ')' >> temp.clp
echo '(bind ?endtime_cpu (cputime))' >> temp.clp
echo '(bind ?endtime_wall (time))' >> temp.clp
echo '(bind ?walltime (- ?endtime_wall ?starttime_wall))' >> temp.clp
echo '(bind ?cputime (- ?endtime_cpu ?starttime_cpu))' >> temp.clp
echo '(printout output "deleting cputime: " ?cputime crlf)' >> temp.clp
echo '(printout output "deleting walltime: " ?walltime crlf)' >> temp.clp
echo '(close output)' >> temp.clp
}


TESTFILES='../data/upper*_pattern*_jess.jess'

(cd ../data; make syslist=jess; cd ../jess)

echo 'TIMEOUT limit is not set for indexing test for jess'
echo 'It usually finishes the tests fast'

rm -f result.txt
for i in $TESTFILES; do
    createFile $i
    ../../scripts/script.sh result.txt jess ./temp.clp
    rm -f temp.clp
done
