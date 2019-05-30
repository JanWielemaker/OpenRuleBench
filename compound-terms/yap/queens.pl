/*
 N-queens program (from xsb examples). Query all solutions.
 
 Test results will be recorded in file './queens_result.txt'

 Times are recorded using xsb system functions: cputime and statistics/2.
*/

test(NStr) :- 
	number_atom(N, NStr),
	open('queens_result.txt', append, Output),
	write(Output, 'queens: '), write(Output, N), nl(Output),
	flush_output(Output),
        statistics(walltime, [WT0,_]),
	T0 is cputime,
	(go(N,_), fail; true),
	T1 is cputime,
        statistics(walltime, [WT1,_]),
	T is T1 - T0,
        WTms is WT1 - WT0,
        WT is WTms * 0.001,
	T_modified is (integer(T*1000) * 0.001),
	WT_modified is (integer(WT*1000) * 0.001),
	write(Output, 'computing cputime: '), write(Output, T_modified), nl(Output),
	write(Output, 'computing walltime: '), write(Output, WT_modified), nl(Output),
	flush_output(Output),
	close(Output).

go( Size, Solution ):-
        poss_rows( Size, PossList ), 
        solve( PossList, 0, [], Solution ).

solve( [Poss1|RestPoss], Col, Current, Final ):-
        Col1 is Col+1, 
        delete( [Poss1|RestPoss], Row, NewPossRows ), 
        safe( Col1, Row, Current ), 
        solve( NewPossRows, Col1, [s( Col1, Row ) | Current], Final ).
solve( [], _, Final, Final ).

delete( [Y|L], X, [Y|M] ):-
        delete( L, X, M ).
delete( [X|L], X, L ).

threaten( X, Y, I, J ):-
        U is X+Y, 
        U is I+J.
threaten( X, Y, I, J ):-
        U is X-Y, 
        U is I-J.

safe( X, Y, [s( I, J )|Rest] ):-
        not( threaten( X, Y, I, J ) ), 
        safe( X, Y, Rest ).
safe( _, _, [] ).

poss_rows( N, R ) :- poss_rows( N, [], R ).

poss_rows( 0, L, L ).
poss_rows( N, K, L ) :- N > 0,
        N1 is N-1, 
        poss_rows( N1, [N|K], L ).

:- unix(argv(NStrList)),
	NStrList = [Num | _],
	test(Num).
