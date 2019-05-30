Large-joins tests include tree-structured joins: dblp_test, join1, join2 and 
mondial_test.

--------------------------------------------------------------------------------
Programs and data in XSB syntax

1. Join1 (Binary)
   Check ./xsb/join/join_*.P for the program.
   a(X, Y)  :- b1(X, Z), b2(Z, Y).
   b1(X, Y) :- c1(X, Z), c2(Z, Y).
   b2(X, Y) :- c3(X, Z), c4(Z, Y).
   c1(X, Y) :- d1(X, Z), d2(Z, Y).

   Test data: facts of c2/2, c3/2, c4/2, d1/2 and d2/2 are randomly generated 
   from a specific domain.

   Query: a/2, b1/2 and b2/2.

   The same program is also duplicated five times and the results are unioned
   with the same queries.

2. Join2
   Check ./xsb/iris_test/ for the program and data.
   Query: q/1.
  
   This test is suggested by IRIS people.

4. Mondial test
   Check ./xsb/mondial_test/ for the program, and ./xsb/mondial_test/ for test 
   data.

   Query: queryrule/3.

5. Dblp test
   Check ./xsb/dblp_test/ for the program, and ./xsb/dblp_test/ for test data.

   Query: queryrule/5.

--------------------------------------------------------------------------------
How to run the tests
				   
1. make for instructions on how to run the tests
   ./test.sh --systems <system-list> --tests <test-list>
   a) <system-list> : the list of system to be tested. 
      System may be cyc, dlv, drools, jena, jess, ontoBroker, owlim, xsb, yap.
      Default value is all systems.
   b) <test-list>: the list of programs to be tested.
      Test may be join, iris, wine, mondial and dblp.
      Default value is all tests.
   c) Examples: 
      i) ./test.sh --systems xsb yap --tests join iris
      	 Test systems xsb and yap for programs binary join and iris test.
      ii) ./test.sh
      	 Test all systems for all programs.

2. make clean
   Clean generated files (class files, xwam files and datafile etc).

3. Results will be automatically collected into tabular formats, and a pdf file
   named 'result_large_joins.pdf' will be generated.
