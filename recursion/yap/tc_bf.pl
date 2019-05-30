/*
 Tansitive closure program. Query all results (both arguments free).
 
 Test results will be recorded in file './tc_result.txt'

 Times are recorded using xsb system functions: cputime and statistics/2.
*/

:- table(tc/2).

tc(X,Y) :- par(X,Y).
tc(X,Y) :- par(X,Z), tc(Z,Y).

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
	open('tc_bf_result.txt', append, Output),
	write(Output, Filename), nl(Output),
	flush_output(Output),
	measureTime([Filename], T, WT),
	write(Output, 'loading cputime:  '), write(Output, T), nl(Output),
	write(Output, 'loading wallitme: '), write(Output, WT), nl(Output),
	flush_output(Output),
	measureTime((tc(1,_), fail; true),T1,WT1),
	T1_modified is (integer(T1*1000) * 0.001),
	WT1_modified is (integer(WT1*1000) * 0.001),
	write(Output, 'computing cputime:  '), write(Output, T1_modified), nl(Output),
	write(Output, 'computing walltime: '), write(Output, WT1_modified), nl(Output),
	flush_output(Output),
	close(Output).

:- unix(argv(FilenameList)),
	FilenameList = [Filename | _],
	test(Filename).
