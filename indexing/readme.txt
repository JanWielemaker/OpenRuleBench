Main memory tests include tests of insertion, selection and deletion of facts of
different formats.

--------------------------------------------------------------------------------
Test:
Insert, select and delete terms of the following formats: p(1,i), p(i,1), p(i,i),
where i is in [1, upper_bound] and upper_bound is set to different values.

--------------------------------------------------------------------------------
How to run the tests

1. make for instructions on how to run the tests
   ./test.sh --systems <system-list>
   a) <system-list> : the list of system to be tested. 
      System may be cyc, dlv, drools, jena, jess, ontoBroker, owlim, xsb, yap.
      Default value is all systems.
   c) Examples: 
      i) ./test.sh --systems xsb yap
      	 Test systems xsb and yap.
	 generation.
      ii) ./test.sh
      	 Test all systems for all programs.

2. make clean
   Clean generated files (class files, xwam files and datafile etc).

3. Results will be automatically collected and a pdf file named 'result_
   main_memory.pdf' will be generated.

