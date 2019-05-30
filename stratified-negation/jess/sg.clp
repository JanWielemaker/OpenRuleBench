(deftemplate par (slot first) (slot second))
(deftemplate sib (slot first) (slot second))
(deftemplate sg  (slot first) (slot second))
(deftemplate ans  (slot first) (slot second))
(deftemplate sg2  (slot first) (slot second))
(deftemplate nonsg  (slot first) (slot second))

(defrule find_sib
	 (or (sib (first ?x))
	     (sib (second ?x))
	     (par (first ?x))
	     (par (second ?x))
	 )
	 =>
	 (assert (sib (first ?x) (second ?x)))
)

(defrule find_sg
	 (or (sib (first ?first) (second ?second))
	     (and (par (first ?first) (second ?mid))
	     	  (sg  (first ?mid)   (second ?mid1))
		  (par (first ?second) (second ?mid1))
	     )
	 )
	 =>
	 (assert (sg (first ?first) (second ?second)))
)

(defrule find_ans
	 (or (par (first ?first) (second ?second))
	     (and (par (first ?first) (second ?mid))
	     	  (ans (first ?mid)   (second ?second))
	     )
	 )
	 =>
	 (assert (ans (first ?first) (second ?second)))
)

(defrule find_nonsg
	 (or (ans (first ?first) (second ?second))
	     (ans (first ?second) (second ?first))
	 )
	 =>
	 (assert (nonsg (first ?first) (second ?second)))
)

(defrule find_sg2
	 (sg (first ?first) (second ?second))
	 (not (nonsg (first ?first) (second ?second)))
	 =>
	 (assert (sg2 (first ?first) (second ?second)))
)

(defquery query-sg
	  (sg (first ?first) (second ?second))
)
