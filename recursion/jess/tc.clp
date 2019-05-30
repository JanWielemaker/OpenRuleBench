(deftemplate par (slot first) (slot second))
(deftemplate tc  (slot first) (slot second))

(defrule find_tc
	 (or (par (first ?first) (second ?second))
	     (and (par (first ?first) (second ?mid))
	     	  (tc (first ?mid) (second ?second))
	     )
	 )
	 =>
	 (assert (tc (first ?first) (second ?second)))
)

(defquery query-tc
	  (tc (first ?first) (second ?second))
)

