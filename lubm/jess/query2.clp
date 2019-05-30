/*******************************************************************
 Test the cpu time and wall time for executing Query 2 in LUBM benchmarks.
 Queries are selected based on section 2.3 of "An Evaluation of Triple-Store Technologies for Large Data Stores" by Rohloff, et.al.
*********************************************************************/

/*
Query2

PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#>
PREFIX ub: <http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#>
SELECT ?X, ?Y, ?Z
WHERE
{?X rdf:type ub:GraduateStudent .
?Y rdf:type ub:University .
?Z rdf:type ub:Department .
?X ub:memberOf ?Z .
?Z ub:subOrganizationOf ?Y .
?X ub:undergraduateDegreeFrom ?Y}

Find the <student, department, university> triples so that the student is a graduate student in the department, the student got his undergraduate degree from the university, the department is part of the university.

This query increases in complexity: 3 classes and 3 properties are involved. Additionally,
there is a triangular pattern of relationships between the objects involved.
*/
(defquery query2
	"run query 2"
		 (GraduateStudent  (s ?x) )
	     (memberOf
			(s ?x)
			(o ?z)
		 )
		 (undergraduateDegreeFrom
			(s ?x)
			(o ?y)
		 )
		 (University (s ?y) )
		 (Department (s ?z) )
		 (subOrganizationOf_0
			(s ?z)
			(o ?y)
		 )
)

(open "jess_result_time.txt" output a)

(bind ?tmx (call java.lang.management.ManagementFactory getThreadMXBean))
(deffunction cputime () (return (* (?tmx getCurrentThreadCpuTime) 1E-9)))
; get times
(bind ?starttime_wall (time))
(bind ?starttime_cpu (cputime))
(run)
(bind ?count (count-query-results query2 ))
(printout output ?count " answer(s) for query 2" crlf)
(bind ?endtime_cpu (cputime))
(bind ?endtime_wall (time))
(bind ?walltime (- ?endtime_wall ?starttime_wall))
(bind ?cputime (- ?endtime_cpu ?starttime_cpu))
(printout output "computing cputime: " ?cputime " sec." crlf)
(printout output "computing walltime: " ?walltime " sec." crlf crlf)


