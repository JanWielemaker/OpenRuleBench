(deftemplate move (slot cur) (slot next))
(deftemplate win (slot val))

(defrule find_win
	 (move (cur ?cur) (next ?next))
	 (not (win (val ?next)))
	 =>
	 (assert (win (val ?cur)))
)

(defquery query-win
	  (win (val ?val))
)
