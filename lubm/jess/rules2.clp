/*******************************************************************
 Rules come from LUBM ontology. 
 The rules related to query 2 are chosen from LUBM ontology, and hand-translated to jess-format.
*******************************************************************/

/*****
 rules
*****/

/*
'memberOf'(X,Y):-
	'worksFor'(X,Y).
*/
(defrule memberOf_worksFor
 (worksFor (s ?x) (o ?y)) 
 => 
 (assert (memberOf (s ?x) (o ?y))) 
)

/*
'worksFor'(X,Y):-
	'headOf'(X,Y).
*/
(defrule worksFor_headOf
 (headOf (s ?x) (o ?y)) 
 => 
 (assert (worksFor (s ?x) (o ?y))) 
)

/*
'University'(Y):-
	'undergraduateDegreeFrom'(_,Y).	
'University'(Y):-
	'degreeFrom'(_,Y).
'University'(X):-
	'hasAlumnus'(X,_).
'University'(Y):-
	'doctoralDegreeFrom'(_,Y).
'University'(Y):-
	'mastersDegreeFrom'(_,Y).
*/
(defrule University_undergraduateDegreeFrom
 (undergraduateDegreeFrom (s ?x) (o ?y)) 
 => 
 (assert (University (s ?y))) 
)
(defrule University_degreeFrom
 (degreeFrom (s ?x) (o ?y)) 
 => 
 (assert (University (s ?y))) 
)
(defrule University_doctoralDegreeFrom
 (doctoralDegreeFrom (s ?x) (o ?y)) 
 => 
 (assert (University (s ?y))) 
)
(defrule University_mastersDegreeFrom
 (mastersDegreeFrom (s ?x) (o ?y)) 
 => 
 (assert (University (s ?y))) 
)
(defrule University_hasAlumnus
 (hasAlumnus (s ?x) (o ?y)) 
 => 
 (assert (University (s ?x))) 
)

/*
'degreeFrom'(X,Y):-
	'doctoralDegreeFrom'(X,Y).
'degreeFrom'(X,Y):-
	'mastersDegreeFrom'(X,Y).
'degreeFrom'(X,Y):-
	'undergraduateDegreeFrom'(X,Y).
*/
(defrule degreeFrom_doctoralDegreeFrom
 (doctoralDegreeFrom (s ?x) (o ?y)) 
 => 
 (assert (degreeFrom (s ?x) (o ?y))) 
)
(defrule degreeFrom_mastersDegreeFrom
 (mastersDegreeFrom (s ?x) (o ?y)) 
 => 
 (assert (degreeFrom (s ?x) (o ?y))) 
)
(defrule degreeFrom_undergraduateDegreeFrom
 (undergraduateDegreeFrom (s ?x) (o ?y)) 
 => 
 (assert (degreeFrom (s ?x) (o ?y))) 
)

/*
'hasAlumnus'(X,Y):-
	'degreeFrom'(Y,X).
*/
(defrule degreeFrom_hasAlumnus
 (hasAlumnus (s ?x) (o ?y)) 
 => 
 (assert (degreeFrom (s ?y) (o ?x))) 
)

/*
'subOrganizationOf_0'(X,Y):-
	'subOrganizationOf'(X,Y).
'subOrganizationOf_0'(X,Z):-
	'subOrganizationOf'(X,Y),'subOrganizationOf_0'(Y,Z).
*/
(defrule rec1_subOrganizationOf
 (subOrganizationOf (s ?x) (o ?y)) 
 => 
 (assert (subOrganizationOf_0 (s ?x) (o ?y))) 
)
(defrule rec2_subOrganizationOf
 (subOrganizationOf (s ?x) (o ?y)) 
 (subOrganizationOf_0 (s ?y) (o ?z)) 
 => 
 (assert (subOrganizationOf_0 (s ?x) (o ?z))) 
)

