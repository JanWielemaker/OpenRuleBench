; define templates
(deftemplate s (slot first) (slot second))
(deftemplate sim (slot first) (slot second))
(deftemplate testAllAdjectiveClusters (slot first) (slot second))

(deftemplate tc  (slot first) (slot second))
(defrule find_tc
	 (or (sim (first ?first) (second ?second))
	     (and (sim (first ?first) (second ?mid))
	     	  (tc (first ?mid) (second ?second))
	     )
	 )
	 =>
	 (assert (tc (first ?first) (second ?second)))
) 

(defrule find_testAllAdjectiveClusters
         (s (first ?synset_id1) (second ?word1))
         (tc (first ?synset_id1) (second ?synset_id2))
         (s (first ?synset_id2) (second ?word2))
         =>
         (assert (testAllAdjectiveClusters (first ?word1) (second ?word2)))
)

(defquery query-testAllAdjectiveClusters
	  (testAllAdjectiveClusters (first ?first) (second ?second))
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(printout t crlf "wn_s.clp" crlf)
(reset)
(load-facts "wn_s.clp")
;(facts)
(printout t crlf "wn_sim.clp" crlf)
(load-facts "wn_sim.clp")
;(facts)
(bind ?tmx (call java.lang.management.ManagementFactory getThreadMXBean))
(deffunction cputime () (return (* (?tmx getCurrentThreadCpuTime) 1E-9)))
; get times
(bind ?starttime_wall (time))
(bind ?starttime_cpu (cputime))
(run)
(bind ?testAllAdjectiveClusters_result (run-query* query-testAllAdjectiveClusters))
(bind ?count 0)
(while (?testAllAdjectiveClusters_result next)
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

