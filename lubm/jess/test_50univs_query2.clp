(open "jess_result_time.txt" output a)
(printout output "./data_50_univs.clp" crlf)
(printout output "Query2" crlf)

(batch templates.clp)
(batch rules2.clp)

(bind ?tmx (call java.lang.management.ManagementFactory getThreadMXBean))
(deffunction cputime () (return (* (?tmx getCurrentThreadCpuTime) 1E-9)))
; get times
(bind ?starttime_wall (time))
(bind ?starttime_cpu (cputime))
(batch data_50_univs.clp)
(bind ?endtime_cpu (cputime))
(bind ?endtime_wall (time))
(bind ?walltime (- ?endtime_wall ?starttime_wall))
(bind ?cputime (- ?endtime_cpu ?starttime_cpu))
(printout output "loading cputime: " ?cputime " sec." crlf)
(printout output "loading walltime: " ?walltime " sec." crlf crlf)

(batch query2.clp)