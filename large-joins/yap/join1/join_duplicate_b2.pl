/*******************************************************************************
  join.P is duplicated for five times, and prefixed with prefix[1..5]_ for the
  derived predicates.
*******************************************************************************/
p1_a(X, Y)  :- p1_b1(X, Z), p1_b2(Z, Y).
p1_b1(X, Y) :- p1_c1(X, Z), c2(Z, Y).
p1_b2(X, Y) :- c3(X, Z), c4(Z, Y).
p1_c1(X, Y) :- d1(X, Z), d2(Z, Y).

p2_a(X, Y)  :- p2_b1(X, Z), p2_b2(Z, Y).
p2_b1(X, Y) :- p2_c1(X, Z), c2(Z, Y).
p2_b2(X, Y) :- c3(X, Z), c4(Z, Y).
p2_c1(X, Y) :- d1(X, Z), d2(Z, Y).

p3_a(X, Y)  :- p3_b1(X, Z), p3_b2(Z, Y).
p3_b1(X, Y) :- p3_c1(X, Z), c2(Z, Y).
p3_b2(X, Y) :- c3(X, Z), c4(Z, Y).
p3_c1(X, Y) :- d1(X, Z), d2(Z, Y).

p4_a(X, Y)  :- p4_b1(X, Z), p4_b2(Z, Y).
p4_b1(X, Y) :- p4_c1(X, Z), c2(Z, Y).
p4_b2(X, Y) :- c3(X, Z), c4(Z, Y).
p4_c1(X, Y) :- d1(X, Z), d2(Z, Y).

p5_a(X, Y)  :- p5_b1(X, Z), p5_b2(Z, Y).
p5_b1(X, Y) :- p5_c1(X, Z), c2(Z, Y).
p5_b2(X, Y) :- c3(X, Z), c4(Z, Y).
p5_c1(X, Y) :- d1(X, Z), d2(Z, Y).

a(X, Y) :- p1_a(X, Y).
a(X, Y) :- p2_a(X, Y).
a(X, Y) :- p3_a(X, Y).
a(X, Y) :- p4_a(X, Y).
a(X, Y) :- p5_a(X, Y).

b1(X, Y) :- p1_b1(X, Y).
b1(X, Y) :- p2_b1(X, Y).
b1(X, Y) :- p3_b1(X, Y).
b1(X, Y) :- p4_b1(X, Y).
b1(X, Y) :- p5_b1(X, Y).

b2(X, Y) :- p1_b2(X, Y).
b2(X, Y) :- p2_b2(X, Y).
b2(X, Y) :- p3_b2(X, Y).
b2(X, Y) :- p4_b2(X, Y).
b2(X, Y) :- p5_b2(X, Y).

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
	open('join_duplicate_result.txt', append, Output),
	measureTime([Filename], LoadT, LoadWT),
	write(Output, 'loading cputime:  '), write(Output, LoadT),nl(Output),
	write(Output, 'loading wallitme: '), write(Output, LoadWT),nl(Output),
	flush_output(Output),
	measureTime((b2(_,_), fail; true),B2T,B2WT),
	write(Output, 'computing cputime:  '), write(Output, B2T),nl(Output),
	write(Output, 'computing walltime: '), write(Output, B2WT),nl(Output),
	flush_output(Output),
	close(Output).

:- unix(argv(FilenameList)),
	FilenameList = [Filename | _],
	test(Filename).
