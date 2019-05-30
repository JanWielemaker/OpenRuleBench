write_s :-
    s(Z,X,C,V,B,N),
    write('s('),
    write(Z),
    write(','),
    write(X),
    write(','''),
    writeStr(C),
    write(''','''),
    writeStr(V),
    write(''','),
    write(B),
    write(','),
    write(N),
    write(').\n'),
    fail.
write_s.

write_g :-
    g(Z,X),
    write('g('),
    write(Z),
    write(','''),
    writeStr(X),
    write(''').\n'),
    fail.
write_g.

writeStr(X):-
    number(X),
    !,
    write(X).
writeStr(X):-
    atom_codes(X,S),
    iter(S,S2),
    atom_codes(X2,S2),    
    !,
    write(X2).

iter([],[]):-
    !.
iter([H|T],[H|T2]):-
    (
     (H > 96,H < 123);
     (H > 64,H < 91)
    ),
    !,
    iter(T,T2).
iter([H|T],T2):-
    iter(T,T2).

    
