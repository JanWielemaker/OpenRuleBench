:- table(isa/2).
:- table(att/3).
:- table(p/4).
:- table(queryrule/3).

isa(prov(Y, X), provi) :- p(_, _, X, Y).
att(prov(Y, X), number, A) :- p(A, _, X, Y).
att(prov(Y, X), number2, D) :- p(_, D, X, Y).
p(A, D, X, Y) :- 
	province(Y,X,D,_,_,_), 
	city(_,X,Y,A,_,_).

queryrule(X,A,D) :-
	isa(prov(X,'cn'),provi),
	att(prov(X,'cn'),number,A),
	att(prov(X,'cn'),number2,D).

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
    measureTime([mondial_data], LoadT, LoadWT),
    write(Output, 'loading cputime:  '), write(Output, LoadT), nl(Output),
    write(Output, 'loading wallitme: '), write(Output, LoadWT), nl(Output),
    flush_output(Output),
    measureTime((queryrule(_,_,_), fail; true),T1,WT1),
    T1_modified is (integer(T1*1000) * 0.001),
    WT1_modified is (integer(WT1*1000) * 0.001),
    write(Output, 'computing cputime:  '), write(Output, T1_modified), nl(Output),
    write(Output, 'computing walltime: '), write(Output, WT1_modified), nl(Output),
    flush_output(Output),
    close(Output).

:- test.
