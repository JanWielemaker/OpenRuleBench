queryrule(X,T,Y,A,M) :- att(X,title,T),att(X,year,Y),att(X,author,A),att(X,month,M).

measureTime(Q, T) :-
        statistics(cputime, T0),
	call(Q),
	statistics(cputime, T1),
	T is T1 - T0.

test :- 
    open('result.txt', append, Output),
    measureTime([dblp_data], LoadT),
    write(Output, 'loading cputime:  '), write(Output, LoadT), nl(Output),
    flush_output(Output),
    measureTime((queryrule(_,_,_,_,_), fail; true),T),
    write(Output, 'computing cputime:  '), write(Output,T), nl(Output),
    write(Output, 'computing walltime:  '), write(Output,T), nl(Output),
    flush_output(Output),
    close(Output).

:- test.
