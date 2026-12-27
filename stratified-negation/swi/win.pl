win(X):- move(X,Y),\+(win(Y)).

measureTime(Q, T, T) :-
	statistics(cputime,T0),
	call(Q),
	statistics(cputime,T1),
	T is T1 - T0.

test(Filename) :-
	open('win_result.txt', append, Output),
	writeln(Output, Filename),
	flush_output(Output),
	measureTime(load_files(Filename, [format(data)]), LoadT, LoadWT),
	write(Output, 'loading cputime:  '), writeln(Output, LoadT),
	write(Output, 'loading wallitme: '), writeln(Output, LoadWT),
	flush_output(Output),
	measureTime((win(_), fail; true),T1,WT1),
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
