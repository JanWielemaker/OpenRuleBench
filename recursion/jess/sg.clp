(deftemplate par (slot first) (slot second))
(deftemplate sib (slot first) (slot second))
(deftemplate sg  (slot first) (slot second))

(defrule find_sib
         (or (sib (first ?x))
             (sib (second ?x))
             (par (first ?x))
             (par (second ?x))
         )
         =>
         (assert (sg (first ?x) (second ?x)))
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

(defquery query-sg
	  (sg (first ?first) (second ?second))
)

