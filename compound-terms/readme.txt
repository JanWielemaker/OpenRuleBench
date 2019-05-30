Compound-term tests include 16-puzzles, N-Queens and Bitrev (from 2007 Online
Prolog programming contest).

--------------------------------------------------------------------------------
Programs in XSB syntax

1. 16 Puzzle
   Initial configuration:
    \Y  1   2   3   4
    X ----------------
    1 | 12  4   8   13
    2 | 9   10  3   11
    3 | 1   7   0   2
    4 | 14  5   15  6
   Represented as a list of positions (X,Y) of tile_0, ..., tile_15. The initial
   state can be represented: 
   [3,3, 3,1, 3,4, 2,3, 1,2, 4,2, 4,4, 3,2, 1,3, 2,1, 2,2, 2,4, 1,1, 1,4, 4,1, 4,3]
  
   We will have to keep all the visited states, and check whether some state is 
   seen before to avoid repeated visits. When keeping the history, a state is
   encoded as a string as 'x0 y0 x1 y1 ... x15 y15', and it is inserted into memory
   to speed up checking.

   Final configuration:
    \Y  1   2   3   4
    X ----------------
    1 | 0   1   2   3
    2 | 4   5   6   7
    3 | 8   9   10  11
    4 | 12  13  14  15
   Represented as a list of position (X,Y) as Final = 
   [1,1, 1,2, 1,3, 1,4, 2,1, 2,2, 2,3, 2,4, 3,1, 3,2, 3,3, 3,4, 4,1, 4,2, 4,3, 4,4]

   A legal move is to change tile_0 to its neighboring titles, and no move and
   proceed beyond the borders.

   DLV program is taken from Asparagus:
   http://asparagus.cs.uni-potsdam.de/?action=single_encoding&id=127.

   It is also refered as 15 puzzle. http://en.wikipedia.org/wiki/Fifteen_puzzle.
   
2. N-Queens
   N-Queens problem is to put N queens on a NxN chessboard without any two queens
   attacking each other. http://en.wikipedia.org/wiki/N_queens.

   Check ./xsb/queens.P for the program. This program is taken from the examples
   of XSB.

3. Bitrev
   This problem is taken from "The Net Version of 14th Prolog Programming 
   Contest". http://www.cs.kuleuven.be/~bmd/PrologProgrammingContests/2007/net2007.html

   The lists are simulated using predicates as List(Position, Element). The
   reason is that some systems (like Jess) will report memory problems when 
   constructing lists of more than 500 elements.

--------------------------------------------------------------------------------
How to run the tests

1. make for instructions on how to run the tests
   bash ./test.sh --systems <system-list> --tests <test-list>
   a) <system-list> : the list of system to be tested. 
      System may be dlv jess ontoBroker prova xsb yap. Default value is all systems.
   b) <test-list>: the list of programs to be tested.
      Test may be puzzle, queens and bitrev. Default value is all tests.
   c) Examples: 
      i) ./test.sh --systems xsb yap --tests queens
         Test systems xsb and yap for programs N-Queens.
      ii) ./test.sh
         Test all systems for all programs.

2. make clean
   Clean generated files (class files, xwam files and datafile etc).

3. Results will be automatically collected and a pdf file named 'result_
   compound_terms.pdf' will be generated.
