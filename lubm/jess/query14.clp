/*******************************************************************
 Test the cpu time and wall time for executing Query 14 in LUBM benchmarks.
 Queries are selected based on section 2.3 of "An Evaluation of Triple-Store Technologies for Large Data Stores" by Rohloff, et.al.
*********************************************************************/

/****
Query14

PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#>
PREFIX ub: <http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#>
SELECT ?X
WHERE {?X rdf:type ub:UndergraduateStudent}

list out all the undergraduate students

This query is the simplest in the test set. This query represents those with large input
and low selectivity and does not assume any hierarchy information or inference.
****/

(defquery query14
	"run query 14"
	(UndergraduateStudent  (s ?x) )
)

(open "jess_result_time.txt" output a)

(bind ?tmx (call java.lang.management.ManagementFactory getThreadMXBean))
(deffunction cputime () (return (* (?tmx getCurrentThreadCpuTime) 1E-9)))
; get times
(bind ?starttime_wall (time))
(bind ?starttime_cpu (cputime))
(run)
(bind ?count (count-query-results query14 ))
(printout output ?count " answer(s) for query 14" crlf)
(bind ?endtime_cpu (cputime))
(bind ?endtime_wall (time))
(bind ?walltime (- ?endtime_wall ?starttime_wall))
(bind ?cputime (- ?endtime_cpu ?starttime_cpu))
(printout output "computing cputime: " ?cputime " sec." crlf)
(printout output "computing walltime: " ?walltime " sec." crlf crlf)

