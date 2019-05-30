%  Interface to Wordnet in Prolog: synonyms,ordered by estimated frequency, hypernyms (Input is a kind of Output), hyponyms (Output is a kind of Input), holonyms (Input is a part of Output) regular and inherited, meronyms (Output is a part of Input) regular and inherited, related forms, troponyms for verbs (Input is a part of Output)  regular and inherited, sentence frames lexical chains
:- dynamic(counter/1).
initCounter :- retractall(counter(_)), assert(counter(0)).
incrementCounter :- retract(counter(N)), N1 is N+1, assert(counter(N1)).
getCounter(Counter):- counter(Counter).

testSameSynset:-
  statistics(cputime,LoadT0),
  ['../data/wn_s.pl'],
  statistics(cputime,LoadT1),
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  statistics(cputime,T0),
  allSameSynset(_Word1,_Word2),
  statistics(cputime,T1),
  T is T1 - T0,
  %getCounter(Counter),write('number solutions = '),write(Counter),nl,
  write('allSameSynset\nloading time:\n'),write(LoadT),nl,write('computing time:\n'),write(T),nl.
sameSynsets(Word1,Word2):-
  s(Synset_id,_W_num1,Word1,_Ss_type1,_Sense_number1,_Tag_count1),
  s(Synset_id,_W_num2,Word2,_Ss_type2,_Sense_number2,_Tag_count2).
  % Word1 \= Word2,
  %incrementCounter,
  %write(Word1),write(':'),write(Word2),nl.
allSameSynset(Word1,Word2):-
  sameSynsets(Word1,Word2),
  fail.
allSameSynset(_Word1,_Word2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
testAllGlosses:-
  statistics(cputime,LoadT0),
  ['../data/wn_s.pl'], ['../data/wn_g.pl'],
  statistics(cputime,LoadT1),
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  statistics(cputime,T0),
  allGlosses(_Word1,_Gloss),
  statistics(cputime,T1),
  T is T1 - T0,
  %getCounter(Counter),write('number solutions = '),write(Counter),nl,
  write('allGlosses\nloading time:\n'),write(LoadT),nl,write('computing time:\n'),write(T),nl.
gloss(Word1,Gloss):-
  s(Synset_id,_W_num1,Word1,_Ss_type1,_Sense_number1,_Tag_count1),
  g(Synset_id,Gloss).
  %incrementCounter,
  %write(Word1),write(':'),write(Word2),nl.
allGlosses(Word1,Gloss):-
  gloss(Word1,Gloss),
  fail.
allGlosses(_Word1,_Gloss).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
testAllDirectHypernyms:-
  statistics(cputime,LoadT0),
  ['../data/wn_s.pl'], ['../data/wn_hyp.pl'],
  statistics(cputime,LoadT1),
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  statistics(cputime,T0),
  allDirectHypernyms(_Word1,_DirectHypernym),
  statistics(cputime,T1),
  T is T1 - T0,
  %getCounter(Counter),write('number solutions = '),write(Counter),nl,
  write('allDirectHypernyms\nloading time:\n'),write(LoadT),nl,write('computing time:\n'),write(T),nl.
directHypernym(Word1,Word2):-
  s(Synset_id1,_W_num1,Word1,_Ss_type1,_Sense_number1,_Tag_count1),
  hyp(Synset_id1,Synset_id2),
  s(Synset_id2,_W_num2,Word2,_Ss_type2,_Sense_number2,_Tag_count2).
  %incrementCounter,
  %write(Word1),write(':'),write(Word2),nl.
allDirectHypernyms(Word1,DirectHypernym):-
  directHypernym(Word1,DirectHypernym),
  fail.
allDirectHypernyms(_Word1,_DirectHypernym).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
testAllDirectHyponyms:-
  index(hyp(0,1)),
  statistics(cputime,LoadT0),
  ['../data/wn_s.pl'], ['../data/wn_hyp.pl'],
  statistics(cputime,LoadT1),
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  statistics(cputime,T0),
  allDirectHyponyms(_Word1,_DirectHyponym),
  statistics(cputime,T1),
  T is T1 - T0,
  %getCounter(Counter),write('number solutions = '),write(Counter),nl,
  write('allDirectHyponyms\nloading time:\n'),write(LoadT),nl,write('computing time:\n'),write(T),nl.
directHyponym(Word1,Word2):-
  s(Synset_id1,_W_num1,Word1,_Ss_type1,_Sense_number1,_Tag_count1),
  hyp(Synset_id2,Synset_id1),
  s(Synset_id2,_W_num2,Word2,_Ss_type2,_Sense_number2,_Tag_count2).
  %incrementCounter,
  %write(Word1),write(':'),write(Word2),nl.
allDirectHyponyms(Word1,DirectHyponym):-
  directHyponym(Word1,DirectHyponym),
  fail.
allDirectHyponyms(_Word1,_DirectHyponym).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
testAllDirectMeronyms:-
  index(mm(0,1)),
  statistics(cputime,LoadT0),
  ['../data/wn_s.pl'], ['../data/wn_mm.pl'],
  statistics(cputime,LoadT1),
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  statistics(cputime,T0),
  allDirectMeronyms(_Word1,_DirectMeronym),
  statistics(cputime,T1),
  T is T1 - T0,
  %getCounter(Counter),write('number solutions = '),write(Counter),nl,
  write('allDirectMeronyms\nloading time:\n'),write(LoadT),nl,write('computing time:\n'),write(T),nl,
  1=1.
directMeronym(Word1,Word2):-
  s(Synset_id1,_W_num1,Word1,_Ss_type1,_Sense_number1,_Tag_count1),
  mm(Synset_id2,Synset_id1),
  s(Synset_id2,_W_num2,Word2,_Ss_type2,_Sense_number2,_Tag_count2).
  %incrementCounter,
  %write(Word1),write(':'),write(Word2),nl.
allDirectMeronyms(Word1,DirectMeronym):-
  directMeronym(Word1,DirectMeronym),
  fail.
allDirectMeronyms(_Word1,_DirectMeronym).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
testAllDirectHolonyms:-
  statistics(cputime,LoadT0),
  ['../data/wn_s.pl'], ['../data/wn_mm.pl'],
  statistics(cputime,LoadT1),
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  statistics(cputime,T0),
  allDirectHolonyms(_Word1,_DirectHolonym),
  statistics(cputime,T1),
  T is T1 - T0,
  %getCounter(Counter),write('number solutions = '),write(Counter),nl,
  write('allDirectHolonyms\nloading time:\n'),write(LoadT),nl,write('computing time:\n'),write(T),nl.
directHolonym(Word1,Word2):-
  s(Synset_id1,_W_num1,Word1,_Ss_type1,_Sense_number1,_Tag_count1),
  mm(Synset_id1,Synset_id2),
  s(Synset_id2,_W_num2,Word2,_Ss_type2,_Sense_number2,_Tag_count2).
  %incrementCounter,
  %write(Word1),write(':'),write(Word2),nl.
allDirectHolonyms(Word1,DirectHolonym):-
  directHolonym(Word1,DirectHolonym),
  fail.
allDirectHolonyms(_Word1,_DirectHolonym).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
testAllDirectTroponyms:-
  statistics(cputime,LoadT0),
  ['../data/wn_s.pl'], ['../data/wn_ent.pl'],
  statistics(cputime,LoadT1),
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  statistics(cputime,T0),
  allDirectTroponyms(_Word1,_DirectTroponym),
  statistics(cputime,T1),
  T is T1 - T0,
  %getCounter(Counter),write('number solutions = '),write(Counter),nl,
  write('allDirectTroponyms\nloading time:\n'),write(LoadT),nl,write('computing time:\n'),write(T),nl.
directTroponym(Word1,Word2):-
  s(Synset_id1,_W_num1,Word1,_Ss_type1,_Sense_number1,_Tag_count1),
  ent(Synset_id1,Synset_id2),
  s(Synset_id2,_W_num2,Word2,_Ss_type2,_Sense_number2,_Tag_count2).
  %incrementCounter,
  %write(Word1),write(':'),write(Word2),nl.
allDirectTroponyms(Word1,DirectTroponym):-
  directTroponym(Word1,DirectTroponym),
  fail.
allDirectTroponyms(_Word1,_DirectTroponym).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
testAllDirectAdjectiveClusters:-
  statistics(cputime,LoadT0),
  ['../data/wn_s.pl'], ['../data/wn_sim.pl'],
  statistics(cputime,LoadT1),
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  statistics(cputime,T0),
  allDirectAdjectiveClusters(_Word1,_DirectAdjectiveClusters),
  statistics(cputime,T1),
  T is T1 - T0,
  %getCounter(Counter),write('number solutions = '),write(Counter),nl,
  write('allDirectAdjectiveClusters\nloading time:\n'),write(LoadT),nl,write('computing time:\n'),write(T),nl.
directAdjectiveClusters(Word1,Word2):-
  s(Synset_id1,_W_num1,Word1,_Ss_type1,_Sense_number1,_Tag_count1),
  sim(Synset_id1,Synset_id2),
  s(Synset_id2,_W_num2,Word2,_Ss_type2,_Sense_number2,_Tag_count2).
  %incrementCounter,
  %write(Word1),write(':'),write(Word2),nl.
allDirectAdjectiveClusters(Word1,DirectAdjectiveClusters):-
  directAdjectiveClusters(Word1,DirectAdjectiveClusters),
  fail.
allDirectAdjectiveClusters(_Word1,_DirectAdjectiveClusters).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
testAllAntonyms:-
  statistics(cputime,LoadT0),
  ['../data/wn_s.pl'], ['../data/wn_ant.pl'],
  statistics(cputime,LoadT1),
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  statistics(cputime,T0),
  allAntonyms(_Word1,_Antonym),
  statistics(cputime,T1),
  T is T1 - T0,
  %%getCounter(Counter),write('number solutions = '),write(Counter),nl,
  write('allAntonyms\nloading time:\n'),write(LoadT),nl,write('computing time:\n'),write(T),nl.
antonym(Word1,Word2):-
  s(Synset_id1,W_num1,Word1,_Ss_type1,_Sense_number1,_Tag_count1),
  ant(Synset_id1,W_num1,Synset_id2,W_num2),
  s(Synset_id2,W_num2,Word2,_Ss_type2,_Sense_number2,_Tag_count2).
  %%incrementCounter,
  %write(Word1),write(':'),write(Word2),nl.
allAntonyms(Word1,Antonym):-
  antonym(Word1,Antonym),
  fail.
allAntonyms(_Word1,_Antonym).
