; define templates
(deftemplate s (slot first) (slot second))
(deftemplate g (slot first) (slot second))
(deftemplate testAllGlosses (slot first) (slot second))

(defrule find_testAllGlosses
         (s (first ?synset_id) (second ?word1))
         (g (first ?synset_id) (second ?gloss))
         =>
         (assert (testAllGlosses (first ?word1) (second ?gloss)))
)

(defquery query-testAllGlosses
	  (testAllGlosses (first ?first) (second ?second))
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(printout t crlf "wn_s.clp" crlf)
(reset)
(load-facts "wn_s.clp")
;(facts)
(printout t crlf "wn_g.clp" crlf)
(load-facts "wn_g.clp")
;(facts)
(bind ?tmx (call java.lang.management.ManagementFactory getThreadMXBean))
(deffunction cputime () (return (* (?tmx getCurrentThreadCpuTime) 1E-9)))
; get times
(bind ?starttime_wall (time))
(bind ?starttime_cpu (cputime))
(run)
(bind ?testAllGlosses_result (run-query* query-testAllGlosses))
(bind ?count 0)
(while (?testAllGlosses_result next)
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

