The recorded time is from the system 'time' command by benchmarking the total
execution time as recommended by DLV authors.

DLV automatically to type conversion, so for database_updates_dlv_4?.dlv, only
half of the tuples are inserted because of type mismatch.

================================================================================
Files
1. database-updates-dg.py
   Data generation program.

2. insert.dlv, select.dlv, droptable.sql
   Test programs.

3. test_result_dlv_database_updates
   Test results.

4. script
   Test script.

5. readme.txt, makefile
  
================================================================================
Generated files:
1. Pattern: p(1), ..., p(N)
   database_updates_dlv_01.dlv:   50,000
   database_updates_dlv_02.dlv:  100,000
   database_updates_dlv_03.dlv:  250,000
   database_updates_dlv_04.dlv:  500,000
   database_updates_dlv_05.dlv:1,000,000
2. Pattern: p(string1), ..., p(stringN)
   database_updates_dlv_21.dlv:   50,000
   database_updates_dlv_22.dlv:  100,000
   database_updates_dlv_23.dlv:  250,000
   database_updates_dlv_24.dlv:  500,000
   database_updates_dlv_25.dlv:1,000,000
3. Pattern:
	p(1, string1), ..., p(N, stringN)
	p(string1, 1), ..., p(stringN, N)
   database_updates_dlv_41.dlv:   50,000
   database_updates_dlv_42.dlv:  100,000
   database_updates_dlv_43.dlv:  250,000
   database_updates_dlv_44.dlv:  500,000
   database_updates_dlv_45.dlv:1,000,000
