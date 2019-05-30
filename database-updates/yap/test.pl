:- use_module(library(myddas)).
?- db_open(mysql,con1,localhost/test,xsb,xsb),
  (db_command(con1, 'drop table yapTable1');true),
  (db_command(con1, 'drop table yapTable2');true),
  write('yapTable1 and yapTable2 dropped'),nl,
  db_create_table(con1, yapTable1, [field(col1,'char(50)',y,y,default)]),
  write('testTable1 created'),nl,
  db_create_table(con1, yapTable2, [field(col1,'char(50)',y,y,default),field(col2,'char(50)',y,y,default)]),
  write('testTable2 created'),nl,
  db_import(con1,yapTable1,yapTable1),
  db_import(con1,yapTable2,yapTable2).

% readfile
readfile(Filename) :- 
  !,
  see(Filename),
  read(T),
  recursive_read(T).

recursive_read(T) :-
  T = end_of_file,
  !, 
  seen.
recursive_read(T) :-
  read(T2),
  recursive_read(T2).

% insert
insert(Filename) :- 
  !,
  see(Filename),
  read(T),
  recursive_insert(T).

recursive_insert(T) :-
  T = end_of_file,
  !,
  seen.
recursive_insert(T) :-
  !,
  insertTerm(T),
  read(T2),
  recursive_insert(T2).

insertTerm(T) :-
  !,
  db_assert(con1,T).

% select
select(Filename) :- 
  !,
  see(Filename),
  read(T),
  recursive_select(T).

recursive_select(T) :-
  T = end_of_file,
  !,
  seen.
recursive_select(T) :-
  !,
  %write('sel '),write(T),nl,
  selectTerm(T),
  read(T2),
  recursive_select(T2).

selectTerm(T) :-
  !,
  call(T).

% delete
delete(Filename) :- 
  !,
  see(Filename),
  read(T),
  recursive_delete(T).

recursive_delete(T) :-
  T = end_of_file,
  !,
  seen.
recursive_delete(T) :-
  !,
  %write('del '),write(T),nl,
  deleteTerm(T),
  read(T2),
  recursive_delete(T2).

deleteTerm(T) :- 
  T = yapTable1(A),
  !,
  getString1(A,S),
  append(S,"\"",S1),
  append("delete from yapTable1 where col1 = \"",S1,D),
  atom_codes(AD,D),
  db_command(con1, AD).
deleteTerm(T) :- 
  T = yapTable2(A,B),
  !,
  getString1(A,AS),
  getString1(B,BS),
  append(AS,"\" and col2=\"",S2),
  append(S2,BS,S3),
  append(S3,"\"",S1),
  append("delete from yapTable1 where col1 = \"",S1,D),
  atom_codes(AD,D),
  db_command(con1, AD).

% helper predicates
append([],L,L).
append([X|L1],L2,[X|L12])  :-  !,append(L1,L2,L12).

getString1(N,NS):-
  number(N),
  !,
  number_string(N,NS).
getString1(A,AS):-  
  atom(A),
  !,
  atom_codes(A,AS).

number_string(N,NS):-
  number_string(N,[],NS).
number_string(N,P,[N1|P]):-
  N > -1,
  N < 10,
  !,
  N1 is N + 48.
number_string(N,P,NS):-
  !,
  N1 is N rem 10,
  T1 is N1 + 48,
  N2 is N // 10,
  number_string(N2,[T1|P],NS).

measureTime(Q, T) :-
  !,
  T0 is cputime,
  call(Q),
  T1 is cputime,
  T is T1 - T0.

test(Filename) :-
  !,
  measureTime(readfile(Filename), ReadTime),
  write('Readfile time = '), write(ReadTime), write(' sec.'),nl,
  measureTime(insert(Filename), InsertAndReadTime),
  InsertTime is InsertAndReadTime - ReadTime,
  write('Insert time = '), write(InsertTime), write(' sec.'),nl,
  measureTime(select(Filename), SelectAndReadTime),
  SelectTime is SelectAndReadTime - ReadTime,
  write('Select time = '), write(SelectTime), write(' sec.'),nl,
  measureTime(delete(Filename), DeleteAndReadTime),
  DeleteTime is DeleteAndReadTime - ReadTime,
  write('Delete time = '), write(DeleteTime), write(' sec.'),nl.

