readfile(Filename) :- 
	see(Filename),
	recursive_read.
recursive_read :-
	read(T),
	(T = end_of_file, seen;
	 recursive_read).

insert(Filename) :- 
	see(Filename),
	recursive_insert.
recursive_insert :- 
	read(T),
	(T = end_of_file, seen; 
	 assert(T), recursive_insert).

select :- (p(_,_), fail; true).

delete :- (p(X,Y), retract(p(X,Y)), fail; true).

measureTime(Q, T, T) :-
	statistics(cputime,T0),
	call(Q),
	statistics(cputime,T1),
	T is T1 - T0.

test(Filename) :- 
	open('result.txt', append, Output),
	writeln(Output, Filename),
	flush_output(Output),
	measureTime(readfile(Filename), ReadTime, WallReadTime),
	write(Output, 'loading cputime: '), writeln(Output, ReadTime), 
	write(Output, 'loading walltime: '), writeln(Output, WallReadTime),
	flush_output(Output),
	measureTime(insert(Filename), InsertAndReadTime, WallInsertAndReadTime),
	InsertTime is InsertAndReadTime - ReadTime,
	WallInsertTime is WallInsertAndReadTime - WallReadTime,
	write(Output, 'inserting cputime: '), writeln(Output, InsertTime),
	write(Output, 'inserting walltime: '), writeln(Output, WallInsertTime),
	flush_output(Output),
	measureTime(select, SelectTime, WallSelectTime),
	write(Output, 'selecting cputime: '), writeln(Output, SelectTime),
	write(Output, 'selecting walltime: '), writeln(Output, WallSelectTime),
	flush_output(Output),
	measureTime(delete, DeleteAndSelectTime,  WallDeleteAndSelectTime),
	DeleteTime is DeleteAndSelectTime - SelectTime,
	WallDeleteTime is WallDeleteAndSelectTime - WallSelectTime,
	write(Output, 'deleting cputime: '), writeln(Output, DeleteTime),
	write(Output, 'deleting walltime: '), writeln(Output, WallDeleteTime),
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
