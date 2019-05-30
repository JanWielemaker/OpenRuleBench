/***********************************************************************
Test the cpu time and wall time for executing Query 1, Query 2 and Query 9 
in LUBM benchmarks.

These queries are selected based on section 2.3 of "An Evaluation of Triple-
Store Technologies for Large Data Stores" by Rohloff, et.al.
***********************************************************************/
:- table query1_1/1, query9_1/3,query2_1/3.

measureTime(Q, T, WT) :-
	statistics(walltime, [WT0,_]),
	T0 is cputime,
	call(Q),
	statistics(walltime, [WT1,_]),
	T1 is cputime,
	T is T1 - T0,
	WTms is WT1 - WT0,
	WT is WTms * 0.001.

test(Filename) :- 
	open('yap_result_time.txt',append, Output),

	write(Output, Filename), nl(Output),
	flush_output(Output),
	measureTime([Filename], T, WT),
	write(Output, 'loading cputime:  '), write(Output, T), write(Output,' sec.'), nl(Output),
	write(Output, 'loading walltime: '), write(Output, WT), write(Output,' sec.'), nl(Output),
	flush_output(Output),

	measureTime(query1,T1,WT1),
	Time1 is (integer(T1*1000) * 0.001),
	Time1_wall is (integer(WT1*1000) * 0.001),
	write(Output,'Query1'), nl(Output),
	write(Output,'computing cputime: '), write(Output,Time1), write(Output,' sec.'), nl(Output),
	write(Output,'computing walltime: '), write(Output,Time1_wall), write(Output,' sec.'), nl(Output), nl(Output),
	flush_output(Output),

	write(Output, Filename), nl(Output),
	write(Output, 'loading cputime:  '), write(Output, T), write(Output,' sec.'), nl(Output),
	write(Output, 'loading walltime: '), write(Output, WT), write(Output,' sec.'), nl(Output),
	flush_output(Output),

	measureTime(query2,T2,WT2),
	Time2 is (integer(T2*1000) * 0.001),
	Time2_wall is (integer(WT2*1000) * 0.001),
	write(Output,'Query2'), nl(Output),
	write(Output,'computing cputime: '), write(Output,Time2), write(Output,' sec.'), nl(Output),
	write(Output,'computing walltime: '), write(Output,Time2_wall), write(Output,' sec.'), nl(Output), nl(Output),
	flush_output(Output),

	write(Output, Filename), nl(Output),
	write(Output, 'loading cputime:  '), write(Output, T), write(Output,' sec.'), nl(Output),
	write(Output, 'loading walltime: '), write(Output, WT), write(Output,' sec.'), nl(Output),
	flush_output(Output),

	measureTime(query9,T9,WT9),
	Time9 is (integer(T9*1000) * 0.001),
	Time9_wall is (integer(WT9*1000) * 0.001),
	write(Output,'Query9'), nl(Output),
	write(Output,'computing cputime: '), write(Output,Time9), write(Output,' sec.'), nl(Output),
	write(Output,'computing walltime: '), write(Output,Time9_wall), write(Output,' sec.'), nl(Output), nl(Output),
	flush_output(Output),

	close(Output).


	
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
query1_1(X):- 
	'takesCourse'(X,'http://www.Department0.University0.edu/GraduateCourse0'),
	'GraduateStudent'(X).

query1:-
	query1_1(X),
	fail.

query1:-
	write('========query1.======'),nl.

/*
Query2

PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#>
PREFIX ub: <http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#>
SELECT ?X, ?Y, ?Z
WHERE
{?X rdf:type ub:GraduateStudent .
?Y rdf:type ub:University .
?Z rdf:type ub:Department .
?X ub:memberOf ?Z .
?Z ub:subOrganizationOf ?Y .
?X ub:undergraduateDegreeFrom ?Y}

Find the <student, department, university> triples so that the student is a graduate student in the department, the student got his undergraduate degree from the university, the department is part of the university.

This query increases in complexity: 3 classes and 3 properties are involved. Additionally,
there is a triangular pattern of relationships between the objects involved.
*/
query2_1(X,Y,Z):- 
	'GraduateStudent'(X),
	'memberOf'(X,Z),
	'undergraduateDegreeFrom'(X,Y),
	'University'(Y),
	'Department'(Z),
	'subOrganizationOf_0'(Z,Y).
	
query2:-
	query2_1(X,Y,Z),
	fail.

query2:-
	write('========query2.======'),nl.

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
query9_1(X,Y,Z):-
	'advisor'(X,Y),
	'teacherOf'(Y,Z),
	'takesCourse'(X,Z),
	'Student'(X),
	'Faculty'(Y),
	'Course'(Z).

query9:-
	query9_1(X,Y,Z),
	fail.
query9:-
	write('========query9.======'),nl.

/******************
run tests
*****************/

:- unix(argv(FilenameList)),
	FilenameList = [Filename | _],
	test(Filename).


