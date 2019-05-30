; define templates
(deftemplate s (slot first) (slot second))
(deftemplate coordinateTerms (slot first) (slot second))

(defrule find_coordinateTerms
         (s (first ?synset_id) (second ?word1))
         (s (first ?synset_id) (second ?word2))
         =>
         (assert (coordinateTerms (first ?word1) (second ?word2)))
)

(defquery query-coordinateTerms
	  (coordinateTerms (first ?first) (second ?second))
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(printout t crlf "wn_s.clp" crlf)
(reset)
(load-facts "wn_s.clp")
;(facts)
(bind ?tmx (call java.lang.management.ManagementFactory getThreadMXBean))
(deffunction cputime () (return (* (?tmx getCurrentThreadCpuTime) 1E-9)))
; get times
(bind ?starttime_wall (time))
(bind ?starttime_cpu (cputime))
(run)
(bind ?coordinateTerms_result (run-query* query-coordinateTerms))
(bind ?count 0)
(while (?coordinateTerms_result next)
       (printout t "")
       (++ ?count)
)
(printout t "the number of answers = " ?count crlf)
(bind ?endtime_cpu (cputime))
(bind ?endtime_wall (time))
(bind ?walltime (- ?endtime_wall ?starttime_wall))
(bind ?cputime (- ?endtime_cpu ?starttime_cpu))
(printout t "Cpu time = " ?cputime crlf)
(printout t "Wall time= " ?walltime crlf crlf)
;(facts)

