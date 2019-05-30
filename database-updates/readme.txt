Database updates tests includes inserting, selecting and deleting facts of
different formats.

The test scripts for this tests are not finished yet. Not all systems are
tested due to time limit.

--------------------------------------------------------------------------------
Test:

Insert, select and delete terms of the following formats:
	p(i), 
	p(f(f(f(i)))), 
	p(string_i), 
	p(f(f(f(string_i)))), 
	p(i, string_i), 
	p(f(f(f(i, string_i)))), p(f(f(f(string_i, i)))), ...,
where i is ranging from 1 to N, and different N values (50K, 100K, 250K, 500K, 1M)
were tested.

