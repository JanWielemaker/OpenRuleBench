Stratified negation tests include win-nonwin and same generation tests.

--------------------------------------------------------------------------------
Programs in XSB syntax

1. Win-nonwin
   win(X):- move(X,Y),tnot(win(Y)).
   Query: win/1.

2. Same generation
   sg(X,X) :- par(X,_).
   sg(X,X) :- par(_,X).
   sg(X,X) :- sib(X,_).
   sg(X,X) :- sib(_,X).
   sg(X,Y) :- sib(X,Y).
   sg(X,Y) :- par(X,Z), sg(Z,Z1), par(Y,Z1).
   ans(X,Y) :- par(X,Y).
   ans(X,Y) :- par(X,Z), ans(Z,Y).
   nonsg(X,Y) :- ans(X,Y).
   nonsg(X,Y) :- ans(Y,X).
   sg2(X,Y) :- sg(X,Y), not(nonsg(X,Y)).
   Query: sg2/1.

--------------------------------------------------------------------------------
Test data

1. Win-nonwin
   move/2 is generated as a binary tree of move(i,2*i), move(i,2*i+1), for i in
   [1, upperbound]

   Upperbound is set to different values as should in the results.

2. Same generation
   Base facts of par/2 and sib/2 are randomly generated from a specified domain.
   We tested data files where par/2 and sib/2 may contain cycles (such as 
   par(1, 2), par(2, 3), par(3, 1), or sib(1, 2), sib(2, 1)).

--------------------------------------------------------------------------------
How to run the tests

1. make for instructions on how to run the tests
   ./test.sh --systems <system-list> --tests <test-list>
   a) <system-list> : the list of system to be tested. 
      System may be dlv, jess, xsb and yap.
      Default value is all systems.
   b) <test-list>: the list of programs to be tested.
      Test may be win and sg for win-nowin and same generation respectively.
      Default value is all tests.
   c) Examples: 
      i) ./test.sh --systems dlv xsb --tests win
      	 Test systems dlv and xsb for program win-nonwin.
      ii) ./test.sh
      	 Test all systems for all programs.

2. make clean
   Clean generated files (class files, xwam files and datafile etc).

3. Results will be automatically collected and a pdf file named 'result_
   stratified_negation.pdf' will be generated.


