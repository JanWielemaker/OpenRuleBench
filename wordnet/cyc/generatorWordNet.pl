% Generator of Cyc tests for Wordnet
:- ['../data/wn_s.pl'].
:- ['../data/wn_g.pl'].
:- ['../data/wn_hyp.pl'].
:- ['../data/wn_mm.pl'].
:- ['../data/wn_ent.pl'].
:- ['../data/wn_sim.pl'].
:- ['../data/wn_ant.pl'].

genCyc(NewFile):-
  tell(NewFile),
  collectFacts,
  told.

collectFacts:-
  collectFacts_s,
  collectFacts_g,
  collectFacts_hyp,
  collectFacts_mm,
  collectFacts_ent,
  collectFacts_sim,
  collectFacts_ant.  

collectFacts_s :-
  s(X,_,Y,_,_,_),
  createNode(X),
  createNode(Y),
  write('(WITH-BOOKKEEPING-INFO'),nl,
  write('  (NEW-BOOKKEEPING-INFO NIL'),nl,
  write('    (THE-DATE) NIL'),nl,
  write('    (THE-SECOND))'),nl,
  write('  (CLET'),nl,
  write('    ('),nl,
  write('      (*THE-CYCLIST* NIL)'),nl,
  write('      (*KE-PURPOSE* NIL))'),nl,
  write('    (KE-ASSERT-NOW'),nl,
  write('      (LIST #$s-predicate #$node-'),writeCyc(X),write(' #$node-'),writeCyc(Y),write(') #$BaseKB)))'),nl,nl,
  fail.  
collectFacts_s.

collectFacts_g :-
  g(X,Y),
  createNode(X),
  createNode(Y),
  write('(WITH-BOOKKEEPING-INFO'),nl,
  write('  (NEW-BOOKKEEPING-INFO NIL'),nl,
  write('    (THE-DATE) NIL'),nl,
  write('    (THE-SECOND))'),nl,
  write('  (CLET'),nl,
  write('    ('),nl,
  write('      (*THE-CYCLIST* NIL)'),nl,
  write('      (*KE-PURPOSE* NIL))'),nl,
  write('    (KE-ASSERT-NOW'),nl,
  write('      (LIST #$g-predicate #$node-'),writeCyc(X),write(' #$node-'),writeCyc(Y),write(') #$BaseKB)))'),nl,nl,
  fail.  
collectFacts_g.

collectFacts_hyp :-
  hyp(X,Y),
  createNode(X),
  createNode(Y),
  write('(WITH-BOOKKEEPING-INFO'),nl,
  write('  (NEW-BOOKKEEPING-INFO NIL'),nl,
  write('    (THE-DATE) NIL'),nl,
  write('    (THE-SECOND))'),nl,
  write('  (CLET'),nl,
  write('    ('),nl,
  write('      (*THE-CYCLIST* NIL)'),nl,
  write('      (*KE-PURPOSE* NIL))'),nl,
  write('    (KE-ASSERT-NOW'),nl,
  write('      (LIST #$hyp-predicate #$node-'),writeCyc(X),write(' #$node-'),writeCyc(Y),write(') #$BaseKB)))'),nl,nl,
  fail.  
collectFacts_hyp.

collectFacts_mm :-
  mm(X,Y),
  createNode(X),
  createNode(Y),
  write('(WITH-BOOKKEEPING-INFO'),nl,
  write('  (NEW-BOOKKEEPING-INFO NIL'),nl,
  write('    (THE-DATE) NIL'),nl,
  write('    (THE-SECOND))'),nl,
  write('  (CLET'),nl,
  write('    ('),nl,
  write('      (*THE-CYCLIST* NIL)'),nl,
  write('      (*KE-PURPOSE* NIL))'),nl,
  write('    (KE-ASSERT-NOW'),nl,
  write('      (LIST #$mm-predicate #$node-'),writeCyc(X),write(' #$node-'),writeCyc(Y),write(') #$BaseKB)))'),nl,nl,
  fail.  
collectFacts_mm.

collectFacts_ent :-
  ent(X,Y),
  createNode(X),
  createNode(Y),
  write('(WITH-BOOKKEEPING-INFO'),nl,
  write('  (NEW-BOOKKEEPING-INFO NIL'),nl,
  write('    (THE-DATE) NIL'),nl,
  write('    (THE-SECOND))'),nl,
  write('  (CLET'),nl,
  write('    ('),nl,
  write('      (*THE-CYCLIST* NIL)'),nl,
  write('      (*KE-PURPOSE* NIL))'),nl,
  write('    (KE-ASSERT-NOW'),nl,
  write('      (LIST #$ent-predicate #$node-'),writeCyc(X),write(' #$node-'),writeCyc(Y),write(') #$BaseKB)))'),nl,nl,
  fail.  
collectFacts_ent.

collectFacts_sim :-
  sim(X,Y),
  createNode(X),
  createNode(Y),
  write('(WITH-BOOKKEEPING-INFO'),nl,
  write('  (NEW-BOOKKEEPING-INFO NIL'),nl,
  write('    (THE-DATE) NIL'),nl,
  write('    (THE-SECOND))'),nl,
  write('  (CLET'),nl,
  write('    ('),nl,
  write('      (*THE-CYCLIST* NIL)'),nl,
  write('      (*KE-PURPOSE* NIL))'),nl,
  write('    (KE-ASSERT-NOW'),nl,
  write('      (LIST #$sim-predicate #$node-'),writeCyc(X),write(' #$node-'),writeCyc(Y),write(') #$BaseKB)))'),nl,nl,
  fail.  
collectFacts_sim.

collectFacts_ant :-
  ant(X,_,Y,_),
  createNode(X),
  createNode(Y),
  write('(WITH-BOOKKEEPING-INFO'),nl,
  write('  (NEW-BOOKKEEPING-INFO NIL'),nl,
  write('    (THE-DATE) NIL'),nl,
  write('    (THE-SECOND))'),nl,
  write('  (CLET'),nl,
  write('    ('),nl,
  write('      (*THE-CYCLIST* NIL)'),nl,
  write('      (*KE-PURPOSE* NIL))'),nl,
  write('    (KE-ASSERT-NOW'),nl,
  write('      (LIST #$ant-predicate #$node-'),writeCyc(X),write(' #$node-'),writeCyc(Y),write(') #$BaseKB)))'),nl,nl,
  fail.  
collectFacts_ant.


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
  !,
  write(X).
writeCyc(X):-
  atom(X),
  !,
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


?- genCyc('wordnet_data.cyc').
