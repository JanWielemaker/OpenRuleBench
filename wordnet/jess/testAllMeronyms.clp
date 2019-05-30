; define templates
(deftemplate s (slot first) (slot second))
(deftemplate mm (slot first) (slot second))
(deftemplate testAllMeronyms (slot first) (slot second))

(deftemplate tc  (slot first) (slot second))
(defrule find_tc
	 (or (mm (first ?first) (second ?second))
	     (and (tc (first ?first) (second ?mid))
	     	  (mm (first ?mid) (second ?second))
	     )
	 )
	 =>
	 (assert (tc (first ?first) (second ?second)))
) 

(defrule find_testAllMeronyms
         (s (first ?synset_id1) (second ?word1))
         (tc (first ?synset_id2) (second ?synset_id1))
         (s (first ?synset_id2) (second ?word2))
         =>
         (assert (testAllMeronyms (first ?word1) (second ?word2)))
)

(defquery query-testAllMeronyms
	  (testAllMeronyms (first ?first) (second ?second))
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(printout t crlf "wn_s.clp" crlf)
(reset)
(load-facts "wn_s.clp")
;(facts)
(printout t crlf "wn_mm.clp" crlf)
(load-facts "wn_mm.clp")
;(facts)
(bind ?tmx (call java.lang.management.ManagementFactory getThreadMXBean))
(deffunction cputime () (return (* (?tmx getCurrentThreadCpuTime) 1E-9)))
; get times
(bind ?starttime_wall (time))
(bind ?starttime_cpu (cputime))
(run)
(bind ?testAllMeronyms_result (run-query* query-testAllMeronyms))
(bind ?count 0)
(while (?testAllMeronyms_result next)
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

