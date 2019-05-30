:- ['mondial.data'].

writeData :- 
    city(X,Y,Z,N1,N2,N3),
    write('city('''),
    write(X),
    write(''','''),
    write(Y),
    write(''','''),
    write(Z),
    write(''','),
    write(N1),
    write(','),
    write(N2),
    write(','),
    write(N3),
    write(').\n'),
    fail.
 writeData.

:- tell('mondial_data.iris'),writeData,told.
