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

measureTime(Q, T) :-
        statistics(cputime, T0),
	call(Q),
	statistics(cputime, T1),
	T is T1 - T0.

test :-
    open('result.txt', append, Output),
    measureTime([mondial_data], LoadT),
    write(Output, 'loading cputime:  '), write(Output, LoadT), nl(Output),
    flush_output(Output),
    measureTime((queryrule(_,_,_), fail; true),T1),
    write(Output, 'computing cputime:  '), write(Output, T1), nl(Output),
    write(Output, 'computing walltime:  '), write(Output, T1), nl(Output),
    flush_output(Output),
    close(Output).

:- test.
