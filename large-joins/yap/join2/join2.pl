:- table(r/5).

p(abcd0).
p(abcd1).
p(abcd2).
p(abcd3).
p(abcd4).
p(abcd5).
p(abcd6).
p(abcd7).
p(abcd8).
p(abcd9).
p(abcd10).
p(abcd11).
p(abcd12).
p(abcd13).
p(abcd14).
p(abcd15).
p(abcd16).
p(abcd17).
p(abcd18).

ra(A,B,C,D,E) :- p(A),p(B),p(C),p(D),p(E).
rb(A,B,C,D,E) :- p(A),p(B),p(C),p(D),p(E).
r(A,B,C,D,E) :- ra(A,B,C,D,E),rb(A,B,C,D,E).
/*The underscores are added to avoid the annoying compiler warnings*/
q(A) :- r(A,_B,_C,_D,_E).
q(B) :- r(_A,B,_C,_D,_E).
q(C) :- r(_A,_B,C,_D,_E).
q(D) :- r(_A,_B,_C,D,_E).
q(E) :- r(_A,_B,_C,_D,E).

measureTime(Q, T, WT) :-
	statistics(walltime, [WT0,_]),
	T0 is cputime,
	call(Q),
	T1 is cputime,
	statistics(walltime, [WT1,_]),
	T is T1 - T0,
	WTms is WT1 - WT0,
	WT is WTms * 0.001.

test :- 
	open('result.txt', append, Output),
	measureTime((q(_), fail; true),T,WT),
	write(Output, 'computing cputime:  '), write(Output, T),nl(Output),
	write(Output, 'computing walltime: '), write(Output, WT),nl(Output),
	flush_output(Output),
	close(Output).

:- test.
