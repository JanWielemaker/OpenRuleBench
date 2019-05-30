:- ['dblp.data'].

writeData :- 
	  att(X,Y,Z),
	  write('att('''),
	  write(X),
	  write(''','''),
	  write(Y),
	  write(''','''),
	  write(Z),
	  write(''').\n'),
	  fail.
 writeData.

:- tell('dblp_data.iris'),writeData,told.
