/*******************************************************************
 Test the cpu time and wall time for executing Query 1 in LUBM benchmarks.
 Queries are selected based on section 2.3 of "An Evaluation of Triple-Store Technologies for Large Data Stores" by Rohloff, et.al.
*********************************************************************/

/****
Query1

PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#>
PREFIX ub: <http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#>
SELECT ?X
WHERE
{?X rdf:type ub:GraduateStudent .
?X ub:takesCourse
http://www.Department0.University0.edu/GraduateCourse0}

list out the graduate students who take a particular graduate course.

This query bears large input and high selectivity. It queries about just one class and one
property and does not assume any hierarchy information or inference.
*****/

(defquery query1
	"run query 1"
	     (takesCourse 
			(s ?x) 
			(o "http://www.Department0.University0.edu/GraduateCourse0")
		 )
	     (GraduateStudent  (s ?x) )	
)

(open "jess_result_time.txt" output a)

(bind ?tmx (call java.lang.management.ManagementFactory getThreadMXBean))
(deffunction cputime () (return (* (?tmx getCurrentThreadCpuTime) 1E-9)))
; get times
(bind ?starttime_wall (time))
(bind ?starttime_cpu (cputime))
(run)
(bind ?count (count-query-results query1 ))
(printout output ?count " answer(s) for query 1" crlf)
(bind ?endtime_cpu (cputime))
(bind ?endtime_wall (time))
(bind ?walltime (- ?endtime_wall ?starttime_wall))
(bind ?cputime (- ?endtime_cpu ?starttime_cpu))
(printout output "computing cputime: " ?cputime " sec." crlf)
(printout output "computing walltime: " ?walltime " sec." crlf crlf)

