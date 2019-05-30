/*******************************************************************
 Rules come from LUBM ontology. 
 The rules related to query 9 are chosen from LUBM ontology, and hand-translated to jess-format.
*******************************************************************/

/*****
 rules
*****/

/*
'Student'(X):-
	'ResearchAssistant'(X).
'Student'(X):-
	'takesCourse'(X,Y),
	'Course'(Y).
'Student'(X):-
	'UndergraduateStudent'(X).
*/
(defrule Student_ResearchAssistant
 (ResearchAssistant (s ?x)) 
 => 
 (assert (Student (s ?x))) 
)
(defrule Student_takesCourse_Course
 (takesCourse (s ?x) (o ?y))
 (Course (s ?y)) 
 => 
 (assert (Student (s ?x))) 
)
(defrule Student_UndergraduateStudent
 (UndergraduateStudent (s ?x)) 
 => 
 (assert (Student (s ?x))) 
)

/*
'Course'(X):-
	'GraduateCourse'(X).
'Course'(Y):-
	'listedCourse'(_,Y).
'Course'(Y):-
	'teacherOf'(_,Y).
'Course'(Y):-
	'teachingAssistantOf'(_,Y).
*/
(defrule Course_GraduateCourse
 (GraduateCourse (s ?x)) 
 => 
 (assert (Course (s ?x))) 
)
(defrule Course_listedCourse
 (listedCourse (s ?x) (o ?y)) 
 => 
 (assert (Course (s ?y))) 
)
(defrule Course_teacherOf
 (teacherOf (s ?x) (o ?y)) 
 => 
 (assert (Course (s ?y))) 
)
(defrule Course_teachingAssistantOf
 (teachingAssistantOf (s ?x) (o ?y)) 
 => 
 (assert (Course (s ?y))) 
)


/*
'Faculty'(X):-
	'Lecturer'(X).
'Faculty'(X):-
	'PostDoc'(X).
'Faculty'(X):-
	'Professor'(X).
'Faculty'(X):-
	'teacherOf'(X,_).
*/
(defrule Faculty_Lecturer
 (Lecturer (s ?x)) 
 => 
 (assert (Faculty (s ?x))) 
)
(defrule Faculty_PostDoc
 (PostDoc (s ?x)) 
 => 
 (assert (Faculty (s ?x))) 
)
(defrule Faculty_Professor
 (Professor (s ?x)) 
 => 
 (assert (Faculty (s ?x))) 
)
(defrule Faculty_teacherOf
 (teacherOf (s ?x) (o ?y)) 
 => 
 (assert (Faculty (s ?x))) 
)

/*
'Professor'(X):-
	'AssistantProfessor'(X).
'Professor'(X):-
	'AssociateProfessor'(X).
'Professor'(X):-
	'FullProfessor'(X).
'Professor'(X):-
	'VisitingProfessor'(X).
'Professor'(X):-
	'Chair'(X).
'Professor'(X):-
	'Dean'(X).
'Professor'(Y):-
	'advisor'(_,Y).
'Professor'(X):-
	'tenured'(X,_).
*/
(defrule Professor_AssistantProfessor
 (AssistantProfessor (s ?x)) 
 => 
 (assert (Professor (s ?x))) 
)
(defrule Professor_AssociateProfessor
 (AssociateProfessor (s ?x)) 
 => 
 (assert (Professor (s ?x))) 
)
(defrule Professor_FullProfessor
 (FullProfessor (s ?x)) 
 => 
 (assert (Professor (s ?x))) 
)
(defrule Professor_VisitingProfessor
 (VisitingProfessor (s ?x)) 
 => 
 (assert (Professor (s ?x))) 
)
(defrule Professor_Chair
 (Chair (s ?x)) 
 => 
 (assert (Professor (s ?x))) 
)
(defrule Professor_Dean
 (Dean (s ?x)) 
 => 
 (assert (Professor (s ?x))) 
)
(defrule Professor_advisor
 (advisor (s ?x) (o ?y)) 
 => 
 (assert (Professor (s ?y))) 
)
(defrule Professor_tenured
 (tenured (s ?x) (o ?y)) 
 => 
 (assert (Professor (s ?x))) 
)


/*
'Chair'(X):-
	'headOf'(X,Y),
	'Department'(Y).
'Dean'(X):-
	'headOf'(X,Y),
	'College'(Y).	
*/
(defrule Chair_headOf_Department
 (headOf (s ?x) (o ?y)) 
 (Department (s ?y))
 => 
 (assert (Chair (s ?x))) 
)
(defrule Dean_headOf_College
 (headOf (s ?x) (o ?y)) 
 (College (s ?y))
 => 
 (assert (Dean (s ?x))) 
)
