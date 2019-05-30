/*******************************************************************************
  Tree structure join operation and other tests. 

  Bound-Free queries.
*******************************************************************************/

a(X, Y)  :- b1(X, Z), b2(Z, Y).

b1(X, Y) :- c1(X, Z), c2(Z, Y).
b2(X, Y) :- c3(X, Z), c4(Z, Y).

c1(X, Y) :- d1(X, Z), d2(Z, Y).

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
	open('join_bf_result.txt', append, Output),
	measureTime([Filename], LoadT, LoadWT),
	write(Output, 'loading cputime:  '), write(Output, LoadT),nl(Output),
	write(Output, 'loading wallitme: '), write(Output, LoadWT),nl(Output),
	flush_output(Output),
	measureTime((b2(1,_), fail; true),B2T,B2WT),
	write(Output, 'computing cputime:  '), write(Output, B2T),nl(Output),
	write(Output, 'computing walltime: '), write(Output, B2WT),nl(Output),
	flush_output(Output),
	close(Output).

:- unix(argv(FilenameList)),
	FilenameList = [Filename | _],
	test(Filename).
