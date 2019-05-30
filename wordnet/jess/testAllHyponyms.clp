; define templates
(deftemplate s (slot first) (slot second))
(deftemplate hyp (slot first) (slot second))
(deftemplate testAllHyponyms (slot first) (slot second))

(deftemplate tc  (slot first) (slot second))
(defrule find_tc
	 (or (hyp (first ?first) (second ?second))
	     (and (hyp (first ?first) (second ?mid))
	     	  (tc (first ?mid) (second ?second))
	     )
	 )
	 =>
	 (assert (tc (first ?first) (second ?second)))
) 

(defrule find_testAllHyponyms
         (s (first ?synset_id1) (second ?word1))
         (tc (first ?synset_id2) (second ?synset_id1))
         (s (first ?synset_id2) (second ?word2))
         =>
         (assert (testAllHyponyms (first ?word1) (second ?word2)))
)

(defquery query-testAllHyponyms
	  (testAllHyponyms (first ?first) (second ?second))
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(printout t crlf "wn_s.clp" crlf)
(reset)
(load-facts "wn_s.clp")
;(facts)
(printout t crlf "wn_hyp.clp" crlf)
(load-facts "wn_hyp.clp")
;(facts)
(bind ?tmx (call java.lang.management.ManagementFactory getThreadMXBean))
(deffunction cputime () (return (* (?tmx getCurrentThreadCpuTime) 1E-9)))
; get times
(bind ?starttime_wall (time))
(bind ?starttime_cpu (cputime))
(run)
(bind ?testAllHyponyms_result (run-query* query-testAllHyponyms))
(bind ?count 0)
(while (?testAllHyponyms_result next)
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

