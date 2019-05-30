/*******************************************************************************
  check ../xsb/bitrev.P for comments
*******************************************************************************/
:- use_module(library(lists)).

/*B is the bitwise representation of N*/
bw(N, B) :-
      (N < 2 
      -> B = [N]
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
power1([],0).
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

/* inlist(pos, val) */
makelist(N) :- makelist(0, N).
makelist(I,N) :-
  (I < N , 
   I1 is I + 1,
   assert(inlist(I, I1)),
   makelist(I1,N)
  ;
   true).

bitrev(N) :-
  twoton(N,Len),
  makelist(Len),
  bitrev1(N, 0, Len).

bitrev1(N, I, Len) :-
  (I < Len,
   br(N,I,CurPos),
   inlist(I, CurVal),
   assert(outlist(CurPos,CurVal)),
   I1 is I + 1,
   bitrev1(N,I1,Len)
  ;
   true).

twoton(1, 2) :- !.
twoton(N, R) :- 
	  N1 is N - 1,
	  twoton(N1, R1),
	  R is R1 * 2.

done(N) :- 
	open('bitrev_result.txt', append, Output),
	write(Output, 'length: '), write(Output, N),nl(Output),
	flush_output(Output),
	statistics(walltime, [WT0,_]),
	T0 is cputime,
	bitrev(N),
	(outlist(_,_), fail; true),
	T1 is cputime,
	statistics(walltime, [WT1,_]),
	T is T1 - T0,
	WTms is WT1 - WT0,
	WT is WTms * 0.001,
	write(Output, 'computing cputime: '),write(Output, T),nl(Output),
	write(Output, 'computing walltime: '),write(Output, WT), nl(Output).

:- unix(argv(LenList)),
    LenList = [Len | _],
    number_atom(LenNum, Len),
    done(LenNum).
