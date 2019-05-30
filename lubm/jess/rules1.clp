/*******************************************************************
 Rules come from LUBM ontology. 
 The rules related to query 1 are chosen from LUBM ontology, and hand-translated to jess-format.
*******************************************************************/

/*****
 rules
*****/

/*
'Student'(X):-
	'takesCourse'(X,Y),
	'Course'(Y).
'Person'(X):-
	'GraduateStudent'(X).
*/
;seems that no rule is needed
