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
	open('result.txt', append, Output),
	write(Output, Filename), nl(Output),
	flush_output(Output),
	measureTime(readfile(Filename), ReadTime, WallReadTime),
	write(Output, 'loading cputime: '), write(Output, ReadTime), nl(Output),
	write(Output, 'loading walltime: '), write(Output, WallReadTime), nl(Output),
	flush_output(Output),
	measureTime(insert(Filename), InsertAndReadTime, WallInsertAndReadTime),
	InsertTime is InsertAndReadTime - ReadTime,
	WallInsertTime is WallInsertAndReadTime - WallReadTime,
	write(Output, 'inserting cputime: '), write(Output, InsertTime), nl(Output), 
	write(Output, 'inserting walltime: '), write(Output, WallInsertTime), nl(Output),
	flush_output(Output),
	measureTime(select, SelectTime, WallSelectTime),
	write(Output, 'selecting cputime: '), write(Output, SelectTime), nl(Output), 
	write(Output, 'selecting walltime: '), write(Output, WallSelectTime), nl(Output), 
	flush_output(Output),
	measureTime(delete, DeleteAndSelectTime, WallDeleteAndSelectTime),
	DeleteTime is DeleteAndSelectTime - SelectTime,
	WallDeleteTime is WallDeleteAndSelectTime - WallSelectTime,
	write(Output, 'deleting cputime: '), write(Output, DeleteTime), nl(Output),
	write(Output, 'deleting walltime: '), write(Output, WallDeleteTime), nl(Output),
	flush_output(Output),
	close(Output).

:- unix(argv(FilenameList)),
	FilenameList = [Filename | _],
	test(Filename).
