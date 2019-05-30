%  Interface to Wordnet in Prolog: synonyms,ordered by estimated frequency, hypernyms (Input is a kind of Output), hyponyms (Output is a kind of Input), holonyms (Input is a part of Output) regular and inherited, meronyms (Output is a part of Input) regular and inherited, related forms, troponyms for verbs (Input is a part of Output)  regular and inherited, sentence frames lexical chains
:- dynamic(counter/1).
initCounter :- retractall(counter(_)), assert(counter(0)).
incrementCounter :- retract(counter(N)), N1 is N+1, assert(counter(N1)).
getCounter(Counter):- counter(Counter).

testSameSynset:-
  LoadT0 is cputime,
  ['../data/wn_s.pl'],
  LoadT1 is cputime,
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  T0 is cputime,
  allSameSynset(_Word1,_Word2),
  T1 is cputime,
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
  LoadT0 is cputime,
  ['../data/wn_s.pl'], ['../data/wn_g.pl'],
  LoadT1 is cputime,
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  T0 is cputime,
  allGlosses(_Word1,_Gloss),
  T1 is cputime,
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
  LoadT0 is cputime,
  ['../data/wn_s.pl'], ['../data/wn_hyp.pl'],
  LoadT1 is cputime,
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  T0 is cputime,
  allDirectHypernyms(_Word1,_DirectHypernym),
  T1 is cputime,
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
testAllHypernyms:-
  LoadT0 is cputime,
  ['../data/wn_s.pl'], ['../data/wn_hyp.pl'],
  LoadT1 is cputime,
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  T0 is cputime,
  allHypernyms(_Word1,_Hypernym),
  T1 is cputime,
  T is T1 - T0,
  %getCounter(Counter),write('number solutions = '),write(Counter),nl,
  write('allHypernyms\nloading time:\n'),write(LoadT),nl,write('computing time:\n'),write(T),nl.
:- table hypernymSynsets/2.
hypernymSynsets(S1,S2):-
  hyp(S1,S2). % direct hypernym sets
hypernymSynsets(S1,S2):-
  hyp(S1,S3),
  hypernymSynsets(S3,S2). % multiple-levels hypernym sets
hypernym(Word1,Word2):-
  s(Synset_id1,_W_num1,Word1,_Ss_type1,_Sense_number1,_Tag_count1),
  hypernymSynsets(Synset_id1,Synset_id2),
  s(Synset_id2,_W_num2,Word2,_Ss_type2,_Sense_number2,_Tag_count2).
  %incrementCounter,
  %write(Word1),write(':'),write(Word2),nl.
allHypernyms(Word1,Hypernym):-
  hypernym(Word1,Hypernym),
  fail.
allHypernyms(_Word1,_Hypernym).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
testAllDirectHyponyms:-
  LoadT0 is cputime,
  ['../data/wn_s.pl'], ['../data/wn_hyp.pl'],
  LoadT1 is cputime,
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  T0 is cputime,
  allDirectHyponyms(_Word1,_DirectHyponym),
  T1 is cputime,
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
testAllHyponyms:-
  LoadT0 is cputime,
  ['../data/wn_s.pl'], ['../data/wn_hyp.pl'],
  LoadT1 is cputime,
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  T0 is cputime,
  allHyponyms(_Word1,_Hyponym),
  T1 is cputime,
  T is T1 - T0,
  %getCounter(Counter),write('number solutions = '),write(Counter),nl,
  write('allHyponyms\nloading time:\n'),write(LoadT),nl,write('computing time:\n'),write(T),nl.
:- table(hyponymSynsets/2).
hyponymSynsets(S2,S1):-
  hyp(S2,S1). % direct hyponym sets
hyponymSynsets(S2,S1):-
  hyp(S3,S1),
  hyponymSynsets(S2,S3). % multiple-levels hyponym sets
hyponym(Word1,Word2):-
  s(Synset_id1,_W_num1,Word1,_Ss_type1,_Sense_number1,_Tag_count1),
  hyponymSynsets(Synset_id2,Synset_id1),
  s(Synset_id2,_W_num2,Word2,_Ss_type2,_Sense_number2,_Tag_count2).
  %incrementCounter,
  %write(Word1),write(':'),write(Word2),nl.
allHyponyms(Word1,Hyponym):-
  hyponym(Word1,Hyponym),
  fail.
allHyponyms(_Word1,_Hyponym).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
testAllDirectMeronyms:-
  LoadT0 is cputime,
  ['../data/wn_s.pl'], ['../data/wn_mm.pl'],
  LoadT1 is cputime,
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  T0 is cputime,
  allDirectMeronyms(_Word1,_DirectMeronym),
  T1 is cputime,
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
testAllMeronyms:-
  LoadT0 is cputime,
  ['../data/wn_s.pl'], ['../data/wn_mm.pl'],
  LoadT1 is cputime,
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  T0 is cputime,
  allMeronyms(_Word1,_Meronym),
  T1 is cputime,
  T is T1 - T0,
  %getCounter(Counter),write('number solutions = '),write(Counter),nl,
  write('allMeronyms\nloading time:\n'),write(LoadT),nl,write('computing time:\n'),write(T),nl.
:- table(meronymSynsets/2).
meronymSynsets(S2,S1):-
  mm(S2,S1). % direct meronym sets
meronymSynsets(S2,S1):-
  mm(S3,S1),
  meronymSynsets(S2,S3). % multiple-levels meronym sets
meronym(Word1,Word2):-
  s(Synset_id1,_W_num1,Word1,_Ss_type1,_Sense_number1,_Tag_count1),
  meronymSynsets(Synset_id2,Synset_id1),
  s(Synset_id2,_W_num2,Word2,_Ss_type2,_Sense_number2,_Tag_count2).
  %incrementCounter,
  %write(Word1),write(':'),write(Word2),nl.
allMeronyms(Word1,Meronym):-
  meronym(Word1,Meronym),
  fail.
allMeronyms(_Word1,_Meronym).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
testAllDirectHolonyms:-
  LoadT0 is cputime,
  ['../data/wn_s.pl'], ['../data/wn_mm.pl'],
  LoadT1 is cputime,
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  T0 is cputime,
  allDirectHolonyms(_Word1,_DirectHolonym),
  T1 is cputime,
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
testAllHolonyms:-
  LoadT0 is cputime,
  ['../data/wn_s.pl'], ['../data/wn_mm.pl'],
  LoadT1 is cputime,
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  T0 is cputime,
  allHolonyms(_Word1,_Holonym),
  T1 is cputime,
  T is T1 - T0,
  %getCounter(Counter),write('number solutions = '),write(Counter),nl,
  write('allHolonyms\nloading time:\n'),write(LoadT),nl,write('computing time:\n'),write(T),nl.
:- table(holonymSynsets/2).
holonymSynsets(S1,S2):-
  mm(S1,S2). % direct holonym sets
holonymSynsets(S1,S2):-
  mm(S1,S3),
  holonymSynsets(S3,S2). % multiple-levels holonym sets
holonym(Word1,Word2):-
  s(Synset_id1,_W_num1,Word1,_Ss_type1,_Sense_number1,_Tag_count1),
  holonymSynsets(Synset_id1,Synset_id2),
  s(Synset_id2,_W_num2,Word2,_Ss_type2,_Sense_number2,_Tag_count2).
  %incrementCounter,
  %write(Word1),write(':'),write(Word2),nl.
allHolonyms(Word1,Holonym):-
  holonym(Word1,Holonym),
  fail.
allHolonyms(_Word1,_Holonym).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
testAllDirectTroponyms:-
  LoadT0 is cputime,
  ['../data/wn_s.pl'], ['../data/wn_ent.pl'],
  LoadT1 is cputime,
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  T0 is cputime,
  allDirectTroponyms(_Word1,_DirectTroponym),
  T1 is cputime,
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
testAllTroponyms:-
  LoadT0 is cputime,
  ['../data/wn_s.pl'], ['../data/wn_ent.pl'],
  LoadT1 is cputime,
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  T0 is cputime,
  allTroponyms(_Word1,_Troponym),
  T1 is cputime,
  T is T1 - T0,
  %getCounter(Counter),write('number solutions = '),write(Counter),nl,
  write('allTroponyms\nloading time:\n'),write(LoadT),nl,write('computing time:\n'),write(T),nl.
:- table(troponymSynsets/2).
troponymSynsets(S1,S2):-
  ent(S1,S2). % direct troponym sets
troponymSynsets(S1,S2):-
  ent(S1,S3),
  troponymSynsets(S3,S2). % multiple-levels troponym sets
troponym(Word1,Word2):-
  s(Synset_id1,_W_num1,Word1,_Ss_type1,_Sense_number1,_Tag_count1),
  troponymSynsets(Synset_id1,Synset_id2),
  s(Synset_id2,_W_num2,Word2,_Ss_type2,_Sense_number2,_Tag_count2).
  %incrementCounter,
  %write(Word1),write(':'),write(Word2),nl.
allTroponyms(Word1,Troponym):-
  troponym(Word1,Troponym),
  fail.
allTroponyms(_Word1,_Troponym).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
testAllDirectAdjectiveClusters:-
  LoadT0 is cputime,
  ['../data/wn_s.pl'], ['../data/wn_sim.pl'],
  LoadT1 is cputime,
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  T0 is cputime,
  allDirectAdjectiveClusters(_Word1,_DirectAdjectiveClusters),
  T1 is cputime,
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
testAllAdjectiveClusters:-
  LoadT0 is cputime,
  ['../data/wn_s.pl'], ['../data/wn_sim.pl'],
  LoadT1 is cputime,
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  T0 is cputime,
  allAdjectiveClusters(_Word1,_AdjectiveClusters),
  T1 is cputime,
  T is T1 - T0,
  %getCounter(Counter),write('number solutions = '),write(Counter),nl,
  write('allAdjectiveClusters\nloading time:\n'),write(LoadT),nl,write('computing time:\n'),write(T),nl.
:- table(adjectiveClusterSynsets/2).
adjectiveClusterSynsets(S1,S2):-
  sim(S1,S2). % direct adjectiveCluster sets
adjectiveClusterSynsets(S1,S2):-
  sim(S1,S3),
  adjectiveClusterSynsets(S3,S2). % multiple-levels adjectiveCluster sets
adjectiveClusters(Word1,Word2):-
  s(Synset_id1,_W_num1,Word1,_Ss_type1,_Sense_number1,_Tag_count1),
  adjectiveClusterSynsets(Synset_id1,Synset_id2),
  s(Synset_id2,_W_num2,Word2,_Ss_type2,_Sense_number2,_Tag_count2).
  %incrementCounter,
  %write(Word1),write(':'),write(Word2),nl.
allAdjectiveClusters(Word1,AdjectiveClusters):-
  adjectiveClusters(Word1,AdjectiveClusters),
  fail.
allAdjectiveClusters(_Word1,_AdjectiveClusters).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
testAllAntonyms:-
  LoadT0 is cputime,
  ['../data/wn_s.pl'], ['../data/wn_ant.pl'],
  LoadT1 is cputime,
  LoadT is LoadT1 - LoadT0,
  %initCounter,
  T0 is cputime,
  allAntonyms(_Word1,_Antonym),
  T1 is cputime,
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
