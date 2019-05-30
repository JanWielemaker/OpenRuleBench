/*
 Same generation program. Query all results (both arguments free).
 
 Test results will be recorded in file './sg_result.txt'

 Times are recorded using yap system functions: cputime and statistics/2.
*/

:- table(sg/2).

sg(X,X) :- par(X,_).
sg(X,X) :- par(_,X).
sg(X,X) :- sib(X,_).
sg(X,X) :- sib(_,X).

sg(X,Y) :- sib(X,Y).
sg(X,Y) :- par(X,Z), sg(Z,Z1), par(Y,Z1).

measureTime(Q, T, WT) :-
	statistics(walltime, [WT0,_]),
	T0 is cputime,
	call(Q),
	T1 is cputime,
	statistics(walltime, [WT1,_]),
	T is T1 - T0,
	WTms is WT1 - WT0,
	WT is WTms * 0.001.

test(Filename) :- 
	open('sg_result.txt', append, Output),
	write(Output, Filename), nl(Output),
	flush_output(Output),
	measureTime([Filename], T, WT),
	write(Output, 'loading cputime:  '), write(Output, T), nl(Output),
	write(Output, 'loading wallitme: '), write(Output, WT), nl(Output),
	flush_output(Output),
	measureTime((sg(_,_), fail; true),T1,WT1),
	T1_modified is (integer(T1*1000) * 0.001),
	WT1_modified is (integer(WT1*1000) * 0.001),
	write(Output, 'computing cputime:  '), write(Output, T1_modified), nl(Output),
	write(Output, 'computing walltime: '), write(Output, WT1_modified), nl(Output),
	flush_output(Output),
	close(Output).

:- unix(argv(FilenameList)),
	FilenameList = [Filename | _],
	test(Filename).
