/*
 N-queens program (from xsb examples). Query all solutions.
 
 Test results will be recorded in file './queens_result.txt'

 Times are recorded using xsb system functions: cputime/1 and walltime/1.
*/

done(N) :- 
	open('queens_result.txt', append, Output),
	write(Output, 'queens: '), writeln(Output, N), 
	flush_output(Output),
	statistics(cputime,T0),
	(go(N,_), fail; true),
	statistics(cputime,T1),
	T is T1 - T0,
	write(Output, 'computing cputime: '), writeln(Output, T),
	write(Output, 'computing walltime: '), writeln(Output, T),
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

% length/2
%length([],0).
%length([_|T],L):-
%  length(T,L1),
%  L is L1 + 1.

% append/3
append([],L,L).
append([H|T],L,[H|R]):-
  append(T,L,R).

% writeln/1
writeln(X):-
  write(X),nl.

% writeln/2
writeln(X,Y):-
  write(X,Y),write(X,'\n').

