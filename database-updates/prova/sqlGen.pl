insert1:- tell('insertSQL1.sql'),insertSQL1(5000),told.

insertSQL1(0):-
  !.
insertSQL1(N):-
  write('INSERT INTO p1 VALUES ('),write(N),write(');'),nl,
  N1 is N-1,
  insertSQL1(N1).

?- insert1.

insert2:- tell('insertSQL2.sql'),insertSQL2(5000),told.

insertSQL2(0):-
  !.
insertSQL2(N):-
  write('INSERT INTO p2 VALUES (\'test'),write(N),write('\');'),nl,
  N1 is N-1,
  insertSQL2(N1).

?- insert2.

insert3:- tell('insertSQL3.sql'),insertSQL3(5000),told.

insertSQL3(0):-
  !.
insertSQL3(N):-
  write('INSERT INTO p3 VALUES ('),write(N),write(',\'test'),write(N),write('\');'),nl,
  N1 is N-1,
  insertSQL3(N1).

?- insert3.
