/***********************************************************************
Test the cpu time and wall time for executing Query 1, Query 9 and Query 14
in LUBM benchmarks.

These queries are selected based on section 2.3 of "An Evaluation of Triple-
Store Technologies for Large Data Stores" by Rohloff, et.al.
***********************************************************************/
:- table query1_1/1, query9_1/3,query14_1/1.

test :- 
	nl,
	query1,
	query9,
	query14.


/*
Query1

PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#>
PREFIX ub: <http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#>
SELECT ?X
WHERE
{?X rdf:type ub:GraduateStudent .
?X ub:takesCourse
http://www.Department0.University0.edu/GraduateCourse0}

list out the graduate students who take a particular graduate course.

This query bears large input and high selectivity. It queries about just one class and one
property and does not assume any hierarchy information or inference.
*/
query1_1(X) :- 
	'takesCourse'(X,'http://www.Department0.University0.edu/GraduateCourse0'),
	'GraduateStudent'(X).

/*
query1_backup(Course) :-
	all(X,query1_1(X,Course),Set),
	length(Set,Length1),
	findall(X,query1_1(X,Course),Bag),
	length(Bag,Length2),
	write('========query1.======'),nl,
	write('number = '), write(Length2), write('  distinct number = '), write(Length1),nl.
*/

query1 :-
	all(X,query1_1(X),Set),
	length(Set,Length),
	write('========query1.======'),nl,
	write('  distinct number of students = '), write(Length),nl.

/*
Query9

PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#>
PREFIX ub: <http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#>
SELECT ?X, ?Y, ?Z
WHERE
{?X rdf:type ub:Student .
?Y rdf:type ub:Faculty .
?Z rdf:type ub:Course .
?X ub:advisor ?Y .
?Y ub:teacherOf ?Z .
?X ub:takesCourse ?Z}

Find the <student, faculty, course> triples so that the faculty is the student's advisor, the student takes the course which is taught by the faculty.

Besides the aforementioned features of class Student and the wide hierarchy of class
Faculty, like Query 2, this query is characterized by the most classes and properties in
the query set and there is a triangular pattern of relationships.
*/	
query9_1(X,Y,Z) :-
	'advisor'(X,Y),
	'teacherOf'(Y,Z),
	'takesCourse'(X,Z),
	'Student'(X),
	'Faculty'(Y),
	'Course'(Z).

/*
query9_backup :-
	all(X,query9_1(X,Y,Z),Set),
	length(Set,Length1),
	findall(X,query9_1(X,Y,Z),Bag),
	length(Bag,Length2),
	write('========query9.======'),nl,
	write(Set),nl,
	write('number = '), write(Length2), write('  distinct number = '), write(Length1),nl.
*/

query9 :-
	all(X,query9_1(X,Y,Z),Set),
	length(Set,Length),
	write('========query9.======'),nl,
	write('  distinct number of students = '), write(Length),nl.

/*
Query14

PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#>
PREFIX ub: <http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#>
SELECT ?X
WHERE {?X rdf:type ub:UndergraduateStudent}

list out all the undergraduate students

This query is the simplest in the test set. This query represents those with large input
and low selectivity and does not assume any hierarchy information or inference.
*/
query14_1(X) :-
	'UndergraduateStudent'(X).

/*
query14_backup :-
	all(X,query14_1(X),Set),
	length(Set,Length1),
	findall(X,query14_1(X),Bag),
	length(Bag,Length2),
	write('========query14.======'),nl,
	write('number = '), write(Length2), write('  distinct number = '), write(Length1),nl.
*/

query14 :-
	all(X,query14_1(X),Set),
	length(Set,Length),
	write('========query14.======'),nl,
	write('  distinct number of students = '), write(Length),nl.

