insertSQL1(0,_R):-
  !.
insertSQL1(N,R):-
  write('INSERT INTO '),write(R),write(' VALUES ('),write(N),write(');'),nl,
  N1 is N-1,
  insertSQL1(N1,R).
insertSQL2(0,_R):-
  !.
insertSQL2(N,R):-
  write('INSERT INTO '),write(R),write(' VALUES (\'test'),write(N),write('\');'),nl,
  N1 is N-1,
  insertSQL2(N1,R).
insertSQL3(0,_R):-
  !.
insertSQL3(N,R):-
  write('INSERT INTO '),write(R),write(' VALUES ('),write(N),write(',\'test'),write(N),write('\');'),nl,
  N1 is N-1,
  insertSQL3(N1,R).

insert50000_p1:- tell('insertSQL50000_p1.sql'),insertSQL1(50000,p1_50000),told.
insert50000_p2:- tell('insertSQL50000_p2.sql'),insertSQL2(50000,p2_50000),told.
insert50000_p3:- tell('insertSQL50000_p3.sql'),insertSQL3(50000,p3_50000),told.
?- insert50000_p1.
?- insert50000_p2.
?- insert50000_p3.

insert100000_p1:- tell('insertSQL100000_p1.sql'),insertSQL1(100000,p1_100000),told.
insert100000_p2:- tell('insertSQL100000_p2.sql'),insertSQL2(100000,p2_100000),told.
insert100000_p3:- tell('insertSQL100000_p3.sql'),insertSQL3(100000,p3_100000),told.
?- insert100000_p1.
?- insert100000_p2.
?- insert100000_p3.

insert250000_p1:- tell('insertSQL250000_p1.sql'),insertSQL1(250000,p1_250000),told.
insert250000_p2:- tell('insertSQL250000_p2.sql'),insertSQL2(250000,p2_250000),told.
insert250000_p3:- tell('insertSQL250000_p3.sql'),insertSQL3(250000,p3_250000),told.
?- insert250000_p1.
?- insert250000_p2.
?- insert250000_p3.

insert500000_p1:- tell('insertSQL500000_p1.sql'),insertSQL1(500000,p1_500000),told.
insert500000_p2:- tell('insertSQL500000_p2.sql'),insertSQL2(500000,p2_500000),told.
insert500000_p3:- tell('insertSQL500000_p3.sql'),insertSQL3(500000,p3_500000),told.
?- insert500000_p1.
?- insert500000_p2.
?- insert500000_p3.

insert1000000_p1:- tell('insertSQL1000000_p1.sql'),insertSQL1(1000000,p1_1000000),told.
insert1000000_p2:- tell('insertSQL1000000_p2.sql'),insertSQL2(1000000,p2_1000000),told.
insert1000000_p3:- tell('insertSQL1000000_p3.sql'),insertSQL3(1000000,p3_1000000),told.
?- insert1000000_p1.
?- insert1000000_p2.
?- insert1000000_p3.
