/*******************************************************************************
  Tree structure join operation and other tests. 

  Bound-Free queries.
*******************************************************************************/

a(X, Y)  :- b1(X, Z), b2(Z, Y).

b1(X, Y) :- c1(X, Z), c2(Z, Y).
b2(X, Y) :- c3(X, Z), c4(Z, Y).

c1(X, Y) :- d1(X, Z), d2(Z, Y).

measureTime(Q, T) :-
        statistics(cputime, T0),
	call(Q),
	statistics(cputime, T1),
	T is T1 - T0.

test(Filename) :-
	open('join_bf_result.txt', append, Output),
	measureTime([Filename], LoadT),
	write(Output, 'loading cputime:  '), write(Output, LoadT),nl(Output),
	flush_output(Output),
	measureTime((b2(1,_), fail; true),B2T),
	write(Output, 'computing cputime:  '), write(Output, B2T),nl(Output),
	write(Output, 'computing walltime:  '), write(Output, B2T),nl(Output),
	flush_output(Output),
	close(Output).


