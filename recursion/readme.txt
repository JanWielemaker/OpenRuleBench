Recursion tests include transitive closure, same generation and IBM wordnet.

--------------------------------------------------------------------------------
Programs in XSB syntax

1. Transitive closure:
   tc(X,Y) :- par(X,Y).
   tc(X,Y) :- par(X,Z), tc(Z,Y).
   Query: tc/2.

2. Same generation:
   sg(X,X) :- par(X,_).
   sg(X,X) :- par(_,X).
   sg(X,X) :- sib(X,_).
   sg(X,X) :- sib(_,X).
   sg(X,Y) :- sib(X,Y).
   sg(X,Y) :- par(X,Z), sg(Z,Z1), par(Y,Z1).
   Query: sg/2.

3. Wine test:
   The wine ontology is a rule-based representation of the well-known
   OWL Wine ontology. http://www.w3.org/TR/2004/REC-owl-guide-20040210/#WinePortal.

   It has 815 rules and 654 facts. Perhaps the most important feature of this 
   test is that a large number of predicates are recursively dependent on each
   other through several rules. This creates large cliques of predicates with
   respect to the depends-on relationship. Such cliques present special problems 
   for top-down engines, and we had to use special optimizations in order for 
   the best of Yap and XSB to pass this test.

   Query: californiawine/1.
   
--------------------------------------------------------------------------------
Test data

1. Transitive closure
   Base facts of par/2 are randomly generated from a specified domain. We tested
   data files where par/2 may contain cycles (such as par(1, 2), par(2, 3), 
   par(3, 1)) and may not contain cycles.

2. Same generation
   Base facts of par/2 and sib/2 are randomly generated from a specified domain.
   We tested data files where par/2 and sib/2 may contain cycles (such as 
   par(1, 2), par(2, 3), par(3, 1), or sib(1, 2), sib(2, 1)) and may not contain
   cycles.

3. Wine
   The included data in the ontology.

--------------------------------------------------------------------------------
How to run the tests

1. make for instructions on how to run the tests
   ./test.sh --systems <system-list> --tests <test-list>
   a) <system-list> : the list of system to be tested. 
      System may be cyc, dlv, drools, jena, jess, ontoBroker, owlim, xsb, yap.
      Default value is all systems.
   b) <test-list>: the list of programs to be tested.
      Test may be tc and sg for transitive closure, same generation.
      Default value is all tests.
   c) Examples: 
      i) ./test.sh --systems xsb yap --tests tc sg
      	 Test systems xsb and yap for programs transitive closure and same
	 generation.
      ii) ./test.sh
      	 Test all systems for all programs.

2. make clean
   Clean generated files (class files, xwam files and datafile etc).

3. Results will be automatically collected and a pdf file named 'result_
   recursion.pdf' will be generated.
