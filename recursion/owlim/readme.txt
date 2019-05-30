Files
1. makefile, readme.txt

2. test.sh
   The test script.

3. script_[sg|tc].sh
   Test scripts. 'sg' for same generation, 'tc' for transitive closure.

4. [sg|tc].[pie|serql]
   Test programs, and corresponding queries.

5. [sg|tc]_result.txt
   Test results for different programs and query patterns.

6. [sg|tc].conf
   The configuration file for sg and tc.

7. ontology/, kb/
   Ontology file directories. Should not be modified.

8. DataFormat.java
   Reformat the input data into RDFS format, so that OWLIM can process it.

Note:
OWLIM's rule engine TRREE will create a directory /tmp/com . This directory has to be shared if multiple users are using the benchmarking suite.
