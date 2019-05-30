% Generator of Cyc tests for DBLP
:- ['dblp.data'].

genCyc(NewFile):-
  tell(NewFile),
  collectFacts,
  told.
collectFacts:-
  collectFacts_att.  

collectFacts_att :-
  att(X,Y,Z),
  createNode(X),
  createNode(Y),
  createNode(Z),
  write('(WITH-BOOKKEEPING-INFO'),nl,
  write('  (NEW-BOOKKEEPING-INFO NIL'),nl,
  write('    (THE-DATE) NIL'),nl,
  write('    (THE-SECOND))'),nl,
  write('  (CLET'),nl,
  write('    ('),nl,
  write('      (*THE-CYCLIST* NIL)'),nl,
  write('      (*KE-PURPOSE* NIL))'),nl,
  write('    (KE-ASSERT-NOW'),nl,
  write('      (LIST #$att-predicate #$node-'),writeCyc(X),write(' #$node-'),writeCyc(Y),write(' #$node-'),writeCyc(Z),write(') #$BaseKB)))'),nl,nl,
  fail.  
collectFacts_att.

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
createNode(X):- 
  write('(WITH-BOOKKEEPING-INFO'),nl,
  write('  (NEW-BOOKKEEPING-INFO NIL'),nl,
  write('    (THE-DATE) NIL'),nl,
  write('    (THE-SECOND))'),nl,
  write('  (CLET'),nl,
  write('    ('),nl,
  write('      (*REQUIRE-CASE-INSENSITIVE-NAME-UNIQUENESS* NIL)'),nl,
  write('      (*THE-CYCLIST* NIL)'),nl,
  write('      (*KE-PURPOSE* NIL))'),nl,
  write('    (KE-CREATE-NOW "node-'),writeCyc(X),write('")))'),nl,nl,
  write('(WITH-BOOKKEEPING-INFO'),nl,
  write('  (NEW-BOOKKEEPING-INFO NIL'),nl,
  write('    (THE-DATE) NIL'),nl,
  write('    (THE-SECOND))'),nl,
  write('  (CLET'),nl,
  write('    ('),nl,
  write('      (*THE-CYCLIST* NIL)'),nl,
  write('      (*KE-PURPOSE* NIL))'),nl,
  write('    (KE-ASSERT-NOW'),nl,
  write('      (LIST #$isa #$node-'),writeCyc(X),write(' #$node-type) #$BaseKB)))'),nl,nl.

writeCyc(X):-
  number(X),
  write(X),
  !.

writeCyc(X):-
  atom_codes(X,SX),
  selectOnlyAcceptedChars(SX,SNX),
  atom_codes(NX,SNX),
  write(NX).

selectOnlyAcceptedChars([],[]).
selectOnlyAcceptedChars([H|T],[H|R]):- 
  (
    (H>96,H<123); %a-z
    (H>64,H<91); %A-Z
    (H>47,H<58); %0-9
    H=45 %-
  ),
  !,
  selectOnlyAcceptedChars(T,R).
selectOnlyAcceptedChars([_|T],[45|R]):- 
  selectOnlyAcceptedChars(T,R).


:- genCyc('dblp.data').
