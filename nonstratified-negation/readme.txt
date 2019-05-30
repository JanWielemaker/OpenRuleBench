Non-stratified negation tests include win-nonwin, and one magic sets transformation 
of a stratified negation.

--------------------------------------------------------------------------------
Programs in XSB syntax

1. Win-nonwin
   win(X):- move(X,Y),tnot(win(Y)).
   Query: win/1.

2. Magic sets tranformation
   The magic sets transformation of the following program:
   a(X) :- g(X).
   a(X) :- b(X,Y), a(Y).
   f(X) :- d(X), tnot(a(X)), h(X, Y), a(Y).
   Query: f/1.

   fb(X) :- magicfb(X), d(X), tnot(ab(X)), h(X, Y), ab(Y).
   ab(X) :- magicab(X), g(X).
   ab(X) :- magicab(X), b(X,Y), ab(Y).
   magicab(Y) :- magicab(X), b(X, Y).
   magicab(Y) :- magicfb(X), d(X), tnot(ab(X)), h(X,Y).
   magicab(X) :- magicfb(X), d(X).
   Query: fb/1.

   This program is taken from the paper: Efficient Bottom-Up Computation of Queries
   on Stratified Databases by I. Balbin, G. S. Port, K. Ramamohanarao, and K.
   Meenakshi.

--------------------------------------------------------------------------------
Test data

1. Win-nonwin
   move/2 is generated as a cycle of move(1,2), move(2,3), ..., move(upperbound-1,
   upperbound), move(upperbound, 1).

   Upperbound is set to different values as should in the results.

2. Magic sets transformation
   Data are randomly generated from a domain of (1, domain size), facts of g/1, 
   d/1 and magicfb/1 are from the whole domain. Facts of h/2, b/2 are generated
   randomly, and there may be cycles in the data.

--------------------------------------------------------------------------------
How to run the tests

1. make for instructions on how to run the tests
   ./test.sh --systems <system-list> --tests <test-list>
   a) <system-list> : the list of system to be tested. 
      System may be dlv and xsb.
      Default value is all systems.
   b) <test-list>: the list of programs to be tested.
      Test may be win and ms for win-nowin and magic sets transformation 
      respectively.
      Default value is all tests.
   c) Examples: 
      i) ./test.sh --systems dlv xsb --tests win
      	 Test systems dlv and xsb for program win-nonwin.
      ii) ./test.sh
      	 Test all systems for all programs.

2. make clean
   Clean generated files (class files, xwam files and datafile etc).

3. Results will be automatically collected and a pdf file named 'result_
   nonstratified_negation.pdf' will be generated.

   

