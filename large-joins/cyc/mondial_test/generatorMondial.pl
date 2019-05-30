% Generator of Cyc tests for mondial
genCyc(OldFile,NewFile):-
  [OldFile],
  tell(NewFile),
  collectFacts,
  told.

collectFacts:-
  collectProvinceFacts,
  collectCityFacts.
  
collectProvinceFacts:-
  province(Y,X,D,_,_,_),
  % create the node X 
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
  write('      (LIST #$isa #$node-'),writeCyc(X),write(' #$node-type) #$BaseKB)))'),nl,nl,

  % create the node Y
  write('(WITH-BOOKKEEPING-INFO'),nl,
  write('  (NEW-BOOKKEEPING-INFO NIL'),nl,
  write('    (THE-DATE) NIL'),nl,
  write('    (THE-SECOND))'),nl,
  write('  (CLET'),nl,
  write('    ('),nl,
  write('      (*REQUIRE-CASE-INSENSITIVE-NAME-UNIQUENESS* NIL)'),nl,
  write('      (*THE-CYCLIST* NIL)'),nl,
  write('      (*KE-PURPOSE* NIL))'),nl,
  write('    (KE-CREATE-NOW "node-'),writeCyc(Y),write('")))'),nl,nl,
  
  write('(WITH-BOOKKEEPING-INFO'),nl,
  write('  (NEW-BOOKKEEPING-INFO NIL'),nl,
  write('    (THE-DATE) NIL'),nl,
  write('    (THE-SECOND))'),nl,
  write('  (CLET'),nl,
  write('    ('),nl,
  write('      (*THE-CYCLIST* NIL)'),nl,
  write('      (*KE-PURPOSE* NIL))'),nl,
  write('    (KE-ASSERT-NOW'),nl,
  write('      (LIST #$isa #$node-'),writeCyc(Y),write(' #$node-type) #$BaseKB)))'),nl,nl,

% create the node D
  write('(WITH-BOOKKEEPING-INFO'),nl,
  write('  (NEW-BOOKKEEPING-INFO NIL'),nl,
  write('    (THE-DATE) NIL'),nl,
  write('    (THE-SECOND))'),nl,
  write('  (CLET'),nl,
  write('    ('),nl,
  write('      (*REQUIRE-CASE-INSENSITIVE-NAME-UNIQUENESS* NIL)'),nl,
  write('      (*THE-CYCLIST* NIL)'),nl,
  write('      (*KE-PURPOSE* NIL))'),nl,
  write('    (KE-CREATE-NOW "node-'),writeCyc(D),write('")))'),nl,nl,
  
  write('(WITH-BOOKKEEPING-INFO'),nl,
  write('  (NEW-BOOKKEEPING-INFO NIL'),nl,
  write('    (THE-DATE) NIL'),nl,
  write('    (THE-SECOND))'),nl,
  write('  (CLET'),nl,
  write('    ('),nl,
  write('      (*THE-CYCLIST* NIL)'),nl,
  write('      (*KE-PURPOSE* NIL))'),nl,
  write('    (KE-ASSERT-NOW'),nl,
  write('      (LIST #$isa #$node-'),writeCyc(D),write(' #$node-type) #$BaseKB)))'),nl,nl,

  % create province-predicate(Y,X,D)
  write('(WITH-BOOKKEEPING-INFO'),nl,
  write('  (NEW-BOOKKEEPING-INFO NIL'),nl,
  write('    (THE-DATE) NIL'),nl,
  write('    (THE-SECOND))'),nl,
  write('  (CLET'),nl,
  write('    ('),nl,
  write('      (*THE-CYCLIST* NIL)'),nl,
  write('      (*KE-PURPOSE* NIL))'),nl,
  write('    (KE-ASSERT-NOW'),nl,
  write('      (LIST #$province-predicate #$node-'),writeCyc(Y),write(' #$node-'),writeCyc(X),write(' #$node-'),writeCyc(D),write(') #$BaseKB)))'),nl,nl,
  fail.  
collectProvinceFacts.

collectCityFacts:-
  city(_,X,Y,A,_,_),
  % create the node X 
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
  write('      (LIST #$isa #$node-'),writeCyc(X),write(' #$node-type) #$BaseKB)))'),nl,nl,

  % create the node Y
  write('(WITH-BOOKKEEPING-INFO'),nl,
  write('  (NEW-BOOKKEEPING-INFO NIL'),nl,
  write('    (THE-DATE) NIL'),nl,
  write('    (THE-SECOND))'),nl,
  write('  (CLET'),nl,
  write('    ('),nl,
  write('      (*REQUIRE-CASE-INSENSITIVE-NAME-UNIQUENESS* NIL)'),nl,
  write('      (*THE-CYCLIST* NIL)'),nl,
  write('      (*KE-PURPOSE* NIL))'),nl,
  write('    (KE-CREATE-NOW "node-'),writeCyc(Y),write('")))'),nl,nl,
  
  write('(WITH-BOOKKEEPING-INFO'),nl,
  write('  (NEW-BOOKKEEPING-INFO NIL'),nl,
  write('    (THE-DATE) NIL'),nl,
  write('    (THE-SECOND))'),nl,
  write('  (CLET'),nl,
  write('    ('),nl,
  write('      (*THE-CYCLIST* NIL)'),nl,
  write('      (*KE-PURPOSE* NIL))'),nl,
  write('    (KE-ASSERT-NOW'),nl,
  write('      (LIST #$isa #$node-'),writeCyc(Y),write(' #$node-type) #$BaseKB)))'),nl,nl,

  % create the node A
  write('(WITH-BOOKKEEPING-INFO'),nl,
  write('  (NEW-BOOKKEEPING-INFO NIL'),nl,
  write('    (THE-DATE) NIL'),nl,
  write('    (THE-SECOND))'),nl,
  write('  (CLET'),nl,
  write('    ('),nl,
  write('      (*REQUIRE-CASE-INSENSITIVE-NAME-UNIQUENESS* NIL)'),nl,
  write('      (*THE-CYCLIST* NIL)'),nl,
  write('      (*KE-PURPOSE* NIL))'),nl,
  write('    (KE-CREATE-NOW "node-'),writeCyc(A),write('")))'),nl,nl,
  
  write('(WITH-BOOKKEEPING-INFO'),nl,
  write('  (NEW-BOOKKEEPING-INFO NIL'),nl,
  write('    (THE-DATE) NIL'),nl,
  write('    (THE-SECOND))'),nl,
  write('  (CLET'),nl,
  write('    ('),nl,
  write('      (*THE-CYCLIST* NIL)'),nl,
  write('      (*KE-PURPOSE* NIL))'),nl,
  write('    (KE-ASSERT-NOW'),nl,
  write('      (LIST #$isa #$node-'),writeCyc(A),write(' #$node-type) #$BaseKB)))'),nl,nl,

  % create city-predicate(X,Y,A)
  write('(WITH-BOOKKEEPING-INFO'),nl,
  write('  (NEW-BOOKKEEPING-INFO NIL'),nl,
  write('    (THE-DATE) NIL'),nl,
  write('    (THE-SECOND))'),nl,
  write('  (CLET'),nl,
  write('    ('),nl,
  write('      (*THE-CYCLIST* NIL)'),nl,
  write('      (*KE-PURPOSE* NIL))'),nl,
  write('    (KE-ASSERT-NOW'),nl,
  write('      (LIST #$city-predicate #$node-'),writeCyc(X),write(' #$node-'),writeCyc(Y),write(' #$node-'),writeCyc(A),write(') #$BaseKB)))'),nl,nl,
  fail.  
collectCityFacts.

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
selectOnlyAcceptedChars([_|T],[45|R]):- %-
  selectOnlyAcceptedChars(T,R).


?- genCyc('mondial.data','mondial_data.cyc').

