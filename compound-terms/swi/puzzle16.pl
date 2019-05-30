/*******************************************************************************
  16 Puzzle Problem, programmed by Senlin Liang.
  
  Initial configuration:
    \Y  1   2   3   4
    X ----------------
    1 | 12  4   8   13
    2 | 9   10  3   11
    3 | 1   7   0   2
    4 | 14  5   15  6
  Represented as a list of positions (X,Y) of tile_0, ..., tile_15. The initial
  state can be represented: 
    [3,3, 3,1, 3,4, 2,3,
     1,2, 4,2, 4,4, 3,2,
     1,3, 2,1, 2,2, 2,4,
     1,1, 1,4, 4,1, 4,3]
  
  We will have to keep all the visited states, and check whether some state is 
  seen before to avoid repeated visits. When keeping the history, a state is
  encoded as a string as 'x0 y0 x1 y1 ... x15 y15', and it is inserted into memory
  to speed up checking.

  Final configuration:
    \Y  1   2   3   4
    X ----------------
    1 | 0   1   2   3
    2 | 4   5   6   7
    3 | 8   9   10  11
    4 | 12  13  14  15
  Represented as a list of position (X,Y) as Final = 
    [1,1, 1,2, 1,3, 1,4,
     2,1, 2,2, 2,3, 2,4,
     3,1, 3,2, 3,3, 3,4,
     4,1, 4,2, 4,3, 4,4]

  A legal move is to change tile_0 to its neighboring titles, and no move and
  proceed beyond the borders.
*******************************************************************************/

:- dynamic state/1.

initial([3,3, 3,1, 3,4, 2,3, 1,2, 4,2, 4,4, 3,2,
         1,3, 2,1, 2,2, 2,4, 1,1, 1,4, 4,1, 4,3]).

final([1,1, 1,2, 1,3, 1,4, 2,1, 2,2, 2,3, 2,4,
       3,1, 3,2, 3,3, 3,4, 4,1, 4,2, 4,3, 4,4]).

/* find the position of tile_0 */
find0([X,Y|_],X,Y).

/* find the tile at (X,Y) */
findTile(X,Y,L,Tile) :- findTile0(X,Y,L,Tile,0).

findTile0(X,Y,[X1,Y1|T],Tile,Count) :-
	(X == X1, Y == Y1 ->
		Tile is Count
	;
		Count1 is Count + 1,
		findTile0(X,Y,T,Tile,Count1)
	).

/* remove a tile (X,Y) from list L, resulting in L1 */
remove(X,Y,[X1,Y1|T],L) :-
	(X == X1, Y == Y1 ->
		L = T
	;
		remove(X,Y,T,L1),
		L = [X1,Y1|L1]
	).

/* insert (X,Y,Tile) to L get N */
insert(X,Y,P,L,N) :-
	(P == 0 ->
		N = [X,Y|L]
	;
		P1 is P - 1,
		L = [X1,Y1|L1],
		insert(X,Y,P1,L1,N1),
		N = [X1,Y1|N1]
	).

/* define legal move in four directions */
right(L,N) :- find0(L,X,Y), Y < 4, Y1 is Y + 1, findTile(X,Y1,L,Tile),
	remove(X,Y,L,L1), remove(X,Y1,L1,L2), 
	L3 = [X,Y1|L2], insert(X,Y,Tile,L3,N).

left(L,N) :- find0(L,X,Y), Y > 1, Y1 is Y - 1, findTile(X,Y1,L,Tile),
	remove(X,Y,L,L1), remove(X,Y1,L1,L2),
	L3 = [X,Y1|L2], insert(X,Y,Tile,L3,N).

up(L,N) :- find0(L,X,Y), X < 4, X1 is X + 1, findTile(X1,Y,L,Tile),
	remove(X,Y,L,L1), remove(X1,Y,L1,L2),
	L3 = [X1,Y|L2], insert(X,Y,Tile,L3,N).

down(L,N) :- find0(L,X,Y), X > 1, X1 is X - 1, findTile(X1,Y,L,Tile),
	remove(X,Y,L,L1), remove(X1,Y,L1,L2),
	L3 = [X1,Y|L2], insert(X,Y,Tile,L3,N).

move(L,N) :- right(L,N).
move(L,N) :- left(L,N).
move(L,N) :- up(L,N).
move(L,N) :- down(L,N).

/* contact elements in L into a string S */
compact([],'').
compact([H|T],S) :- 
	compact(T,TS),
	term_to_atom(H,HS),
	atom_concat(HS,TS,S).

done(C) :-
	open('puzzle_result.txt', append, Output),
	write(Output, 'steps: '), writeln(Output, C),
	flush_output(Output),
	statistics(cputime,T0),
	initial(L),
	compact(L,LS),
	assert(state(LS)),
	(find(L,0,C); true),
	statistics(cputime,T1),
	T is T1 - T0,
	write(Output, 'computing cputime: '),writeln(Output, T),
	write(Output, 'computing walltime: '),writeln(Output, T),
	flush_output(Output),
	close(Output).

find(L,Step,C) :- 
     Step < C,
     final(F),
     L == F.

find(L,Step,C) :- 
     Step < C, 
     move(L,N),
     compact(N,NS),
     (state(NS) ->
	fail
     ;
	assert(state(NS))
     ),
     Step1 is Step + 1,
     find(N,Step1,C).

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
