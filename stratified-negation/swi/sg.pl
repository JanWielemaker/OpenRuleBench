/* Anybody is same generation with itself */
sg(X,X) :- par(X,_).
sg(X,X) :- par(_,X).
sg(X,X) :- sib(X,_).
sg(X,X) :- sib(_,X).

sg(X,Y) :- sib(X,Y).
sg(X,Y) :- par(X,Z), sg(Z,Z1), par(Y,Z1).

/* ancestor relation */
ans(X,Y) :- par(X,Y).
ans(X,Y) :- par(X,Z), ans(Z,Y).

/* ancestors are not same generations */
nonsg(X,Y) :- ans(X,Y).
nonsg(X,Y) :- ans(Y,X).

sg2(X,Y) :- sg(X,Y), not(nonsg(X,Y)).

measureTime(Q, T, T) :-
	statistics(cputime,T0),
	call(Q),
	statistics(cputime,T1),
	T is T1 - T0.

test(Filename) :- 
	open('sg_result.txt', append, Output),
	writeln(Output, Filename),
	flush_output(Output),
	measureTime(consult(Filename), LoadT, LoadWT),
	write(Output, 'loading cputime:  '), writeln(Output, LoadT),
	write(Output, 'loading wallitme: '), writeln(Output, LoadWT),
	flush_output(Output),
	measureTime((sg2(_,_), fail; true),T1,WT1),
	write(Output, 'computing cputime:  '), writeln(Output, T1),
	write(Output, 'computing walltime: '), writeln(Output, WT1),
	flush_output(Output),
	close(Output).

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
