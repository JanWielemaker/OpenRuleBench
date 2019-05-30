:-['../data/wn_ant.pl'].
:-['../data/wn_ent.pl'].
:-['../data/wn_g.pl'].
:-['../data/wn_hyp.pl'].
:-['../data/wn_mm.pl'].
:-['../data/wn_s.pl'].
:-['../data/wn_sim.pl'].
:-[string].

generateWn_ant:-
  tell('wn_ant.clp'),
  recWn_ant.
generateWn_ant:-
  told.
recWn_ant:-
  ant(SynsetId1,_,SynsetId2,_),
  write('(ant (first '),
  write(SynsetId1),
  write(') (second '),
  write(SynsetId2),
  write('))'),
  nl, 
  fail.
%?- generateWn_ant.

generateWn_ent:-
  tell('wn_ent.clp'),
  recWn_ent.
generateWn_ent:-
  told.
recWn_ent:-
  ent(SynsetId1,SynsetId2),
  write('(ent (first '),
  write(SynsetId1),
  write(') (second '),
  write(SynsetId2),
  write('))'),
  nl, 
  fail.
%?- generateWn_ent.

generateWn_g:-
  tell('wn_g.clp'),
  recWn_g.
generateWn_g:-
  told.
recWn_g:-
  g(SynsetId1,Gloss),
  write('(g (first '),
  write(SynsetId1),
  write(') (second "'),
  atom_codes(Gloss,GlossL),
  string:replaceAll(GlossL,[34],[],GlossL2),
  atom_codes(Gloss2,GlossL2),
  write(Gloss2),
  write('"))'),
  nl, 
  fail.
?- generateWn_g.

generateWn_hyp:-
  tell('wn_hyp.clp'),
  recWn_hyp.
generateWn_hyp:-
  told.
recWn_hyp:-
  hyp(SynsetId1,SynsetId2),
  write('(hyp (first '),
  write(SynsetId1),
  write(') (second '),
  write(SynsetId2),
  write('))'),
  nl, 
  fail.
%?- generateWn_hyp.

generateWn_mm:-
  tell('wn_mm.clp'),
  recWn_mm.
generateWn_mm:-
  told.
recWn_mm:-
  mm(SynsetId1,SynsetId2),
  write('(mm (first '),
  write(SynsetId1),
  write(') (second '),
  write(SynsetId2),
  write('))'),
  nl, 
  fail.
%?- generateWn_mm.

generateWn_s:-
  tell('wn_s.clp'),
  recWn_s.
generateWn_s:-
  told.
recWn_s:-
  s(SynsetId,_,Word,_,_,_),
  write('(s (first '),
  write(SynsetId),
  write(') (second "'),
  write(Word),
  write('"))'),
  nl, 
  fail.
%?- generateWn_s.

generateWn_sim:-
  tell('wn_sim.clp'),
  recWn_sim.
generateWn_sim:-
  told.
recWn_sim:-
  sim(SynsetId1,SynsetId2),
  write('(sim (first '),
  write(SynsetId1),
  write(') (second '),
  write(SynsetId2),
  write('))'),
  nl, 
  fail.
?- generateWn_sim.
