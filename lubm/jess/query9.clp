/*******************************************************************
 Test the cpu time and wall time for executing Query 9 in LUBM benchmarks.
 Queries are selected based on section 2.3 of "An Evaluation of Triple-Store Technologies for Large Data Stores" by Rohloff, et.al.
*********************************************************************/

/*
Query9

PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#>
PREFIX ub: <http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#>
SELECT ?X, ?Y, ?Z
WHERE
{?X rdf:type ub:Student .
?Y rdf:type ub:Faculty .
?Z rdf:type ub:Course .
?X ub:advisor ?Y .
?Y ub:teacherOf ?Z .
?X ub:takesCourse ?Z}

Find the <student, faculty, course> triples so that the faculty is the student's advisor, the student takes the course which is taught by the faculty.

Besides the aforementioned features of class Student and the wide hierarchy of class
Faculty, like Query 2, this query is characterized by the most classes and properties in
the query set and there is a triangular pattern of relationships.
*/
(defquery query9
	"run query 9"
	     (advisor
			(s ?x)
			(o ?y)
		 )
		 (teacherOf
			(s ?y)
			(o ?z)
		 )
		 (takesCourse
			(s ?x)
			(o ?z)
		 )
		 (Student  (s ?x) )
		 (Faculty  (s ?y) )
		 (Course  (s ?z) )
)

(deftemplate rulequery9 "rulequery9" (slot s (default "")) )

(defrule rulequery9
 	     (advisor
			(s ?x)
			(o ?y)
		 )
		 (teacherOf
			(s ?y)
			(o ?z)
		 )
		 (takesCourse
			(s ?x)
			(o ?z)
		 )
		 (Student  (s ?x) )
		 (Faculty  (s ?y) )
		 (Course  (s ?z) )
 => 
 (assert (rulequery9 (s ?x))) 
)

(defquery query9_1
	"run query 9"
	(rulequery9 (s ?x))
)

(open "jess_result_time.txt" output a)

(bind ?tmx (call java.lang.management.ManagementFactory getThreadMXBean))
(deffunction cputime () (return (* (?tmx getCurrentThreadCpuTime) 1E-9)))
; get times
(bind ?starttime_wall (time))
(bind ?starttime_cpu (cputime))
(run)
(bind ?count (count-query-results query9_1 ))
(printout output ?count " answer(s) for query 9" crlf)
(bind ?endtime_cpu (cputime))
(bind ?endtime_wall (time))
(bind ?walltime (- ?endtime_wall ?starttime_wall))
(bind ?cputime (- ?endtime_cpu ?starttime_cpu))
(printout output "computing cputime: " ?cputime " sec." crlf)
(printout output "computing walltime: " ?walltime " sec." crlf crlf)


