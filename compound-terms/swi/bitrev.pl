/*******************************************************************************
  This problem is taken from "The Net Version of 14th Prolog Programming 
  Contest", and the solution is provided by Senlin Liang.

  The lists are simulated using predicates as List(Position, Element). The
  reason is that some systems (like Jess) will report memory problems when 
  constructing lists of more than 500 elements.

  Write a predicate bitrev/2 which accepts as first argument a list L of length 
  2N for some N, and which unifies the second argument with a permutation P of 
  L such that if x is the ith element in L, then the bitrev(N, i)th element of 
  P is this very x. We start counting positions from 0.
  
  For a given i, bitrev(N, i) is the number you get by reading the N bits of the
  binary representation of i in reverse, so, bitrev(4, 12) = rev(11002) = 00112
  = 3 and bitrev(5, 12) = rev(011002) = 001102 = 6. 
  
  The nature of the elements is unspecified: atoms, integers, terms or variables
  ... There can be duplicates in the list L.
  
  There is a bonus for a pure Prolog program that works for any instantiation 
  of the query. This bonus consists in the subtraction of 20 minutes from your 
  total submission time. Be careful not to use impure built-in or library
  predicates ! Ah, small detail: you can’t use arithmetic even if you are not 
  going for the bonus ! In particular, your can’t use any number in your program.

  Examples:
        ?- bitrev([a,b],L).
        L = [a,b]
        ?- bitrev([a,b,c,d],L).
        L = [a,c,b,d]
        ?- bitrev(L,[1,2,3,4,5,6,7,8]).
        L = [1,5,3,7,2,6,4,8]
        ?- bitrev(In,Out).
        In = []
        Out = [] ;
        In = [_G252]
        Out = [_G252] ;
        In = [_G252, _G255]
        Out = [_G252, _G255] ;
        In = [_G252, _G255, _G273, _G279]
        Out = [_G252, _G273, _G255, _G279]
  
  Thanks to Thomas Conway for suggesting this problem for the 1996 contest.
*******************************************************************************/

/*B is the bitwise representation of N*/
bw(N, B) :-
  (N < 2
  ->
    B = [N]
  ;
    N1 is N//2,
    N2 is N mod 2,
    bw(N1, B1),
    append(B1,[N2],B)
  ).

pad(B,0,B).
pad(B,N,B1) :-
  N1 is N -1,
  pad(B,N1,B2),
  append([0],B2,B1).

rev([],[]).
rev([H|T],R) :-
  rev(T,R1),
  append(R1,[H],R).

/*P is the number represented by list L*/
power(L,P) :-
  rev(L,L1),
  power1(L1,P).
power1([],0) :- !.
power1([H|T],P) :-
  power1(T,P1),
  P is P1*2 + H.

/*R is bitrev(N,i)*/
br(N,I,R) :-
  bw(I,B),
  length(B,L),
  (L < N
  ->
    Diff is N - L,
    pad(B,Diff,B1)
  ;
    B1 = B
  ),
  rev(B1,R1),
  power(R1,R).

makelist(N) :- makelist(N,0).
makelist(N,I) :-
  (I < N 
  -> 
    I1 is I + 1,
    assert(inlist(I, I1)),
    makelist(N, I1)
  ; true).
   
/* the first case of bitrev/2, In is a list*/
bitrev(N) :-
  twoton(N,Len),
  makelist(Len),
  bitrev(N,0,Len).

bitrev(N,I,Len) :- 
  (I < Len
  ->
    br(N,I,CurPos),
    inlist(I,CurVal),
    assert(outlist(CurPos,CurVal)),
    I1 is I + 1,
    bitrev(N,I1, Len)
  ; true).

twoton(1, 2) :- !.
twoton(N, R) :- 
	  N1 is N - 1,
	  twoton(N1, R1),
	  R is R1 * 2.

done(N) :- 
	open('bitrev_result.txt', append, Output),
	write(Output, 'length: '), writeln(Output, N),
	flush_output(Output),
	statistics(cputime,T0),
	bitrev(N),
	(outlist(_,_), fail; true),
	statistics(cputime,T1),
	T is T1 - T0,
	write(Output, 'computing cputime: '),writeln(Output, T),
	write(Output, 'computing walltime: '),writeln(Output, T),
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
