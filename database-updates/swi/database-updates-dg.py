################################################################################
# Generate testfiles for database updates
#
# Generate the files as described in python/ directory
################################################################################

import sys

class TestFile:
    def __init__(self, _upperBound, _filename, _predicateName):
        self.upperBound = _upperBound
        self.filename = _filename
        self.predicateName = _predicateName

    def GenerateProlog1(self):
        _filename = self.filename
        fout = open(_filename, 'w')
        for i in range(self.upperBound):
            fout.write(self.predicateName+"("+ str(i+1) + ").\n")
        fout.close()
        print(_filename, " is generated\n")

    def GenerateProlog11(self):
        _filename = self.filename
        fout = open(_filename, 'w')
        for i in range(self.upperBound):
            fout.write(self.predicateName+"(f(f(f("+ str(i+1) + ")))).\n")
        fout.close()
        print(_filename, " is generated\n")

    def GenerateProlog2(self):
        _filename = self.filename
        fout = open(_filename, 'w')
        for i in range(self.upperBound):
            fout.write(self.predicateName+"(string"+ str(i+1) + ").\n")
        fout.close()
        print(_filename, " is generated\n")

    def GenerateProlog12(self):
        _filename = self.filename
        fout = open(_filename, 'w')
        for i in range(self.upperBound):
            fout.write(self.predicateName+"(f(f(f(string"+ str(i+1) + ")))).\n")
        fout.close()
        print(_filename, " is generated\n")

    def GenerateProlog3(self):
        _filename = self.filename
        fout = open(_filename, 'w')
        for i in range(self.upperBound):
            fout.write(self.predicateName+"("+ str(i+1) + ",string" + str(i+1) + ").\n")
            fout.write(self.predicateName+"(string"+ str(i+1) + "," + str(i+1) + ").\n")
        fout.close()
        print(_filename, " is generated\n")

    def GenerateProlog13(self):
        _filename = self.filename
        fout = open(_filename, 'w')
        for i in range(self.upperBound):
            fout.write(self.predicateName+"(f(f(f("+ str(i+1) + ",string" + str(i+1) + ")))).\n")
            fout.write(self.predicateName+"(f(f(f(string"+ str(i+1) + "," + str(i+1) + ")))).\n")
        fout.close()
        print(_filename, " is generated\n")


testFile1 = TestFile(50000, "database_updates_swi_01.pl", "p")
testFile1.GenerateProlog1()

testFile1 = TestFile(100000, "database_updates_swi_02.pl", "p")
testFile1.GenerateProlog1()

testFile1 = TestFile(250000, "database_updates_swi_03.pl", "p")
testFile1.GenerateProlog1()

testFile1 = TestFile(500000, "database_updates_swi_04.pl", "p")
testFile1.GenerateProlog1()

testFile1 = TestFile(1000000, "database_updates_swi_05.pl", "p")
testFile1.GenerateProlog1()


################################################################################
testFile11 = TestFile(50000, "database_updates_swi_11.pl", "p")
testFile11.GenerateProlog11()

testFile11 = TestFile(100000, "database_updates_swi_12.pl", "p")
testFile11.GenerateProlog11()

testFile11 = TestFile(250000, "database_updates_swi_13.pl", "p")
testFile11.GenerateProlog11()

testFile11 = TestFile(500000, "database_updates_swi_14.pl", "p")
testFile11.GenerateProlog11()

testFile11 = TestFile(1000000, "database_updates_swi_15.pl", "p")
testFile11.GenerateProlog11()


################################################################################
testFile2 = TestFile(50000, "database_updates_swi_21.pl", "p")
testFile2.GenerateProlog2()

testFile2 = TestFile(100000, "database_updates_swi_22.pl", "p")
testFile2.GenerateProlog2()

testFile2 = TestFile(250000, "database_updates_swi_23.pl", "p")
testFile2.GenerateProlog2()

testFile2 = TestFile(500000, "database_updates_swi_24.pl", "p")
testFile2.GenerateProlog2()

testFile2 = TestFile(1000000, "database_updates_swi_25.pl", "p")
testFile2.GenerateProlog2()


################################################################################
testFile12 = TestFile(50000, "database_updates_swi_31.pl", "p")
testFile12.GenerateProlog12()

testFile12 = TestFile(100000, "database_updates_swi_32.pl", "p")
testFile12.GenerateProlog12()

testFile12 = TestFile(250000, "database_updates_swi_33.pl", "p")
testFile12.GenerateProlog12()

testFile12 = TestFile(500000, "database_updates_swi_34.pl", "p")
testFile12.GenerateProlog12()

testFile12 = TestFile(1000000, "database_updates_swi_35.pl", "p")
testFile12.GenerateProlog12()


################################################################################
testFile6 = TestFile(50000, "database_updates_swi_41.pl", "p")
testFile6.GenerateProlog3()

testFile6 = TestFile(100000, "database_updates_swi_42.pl", "p")
testFile6.GenerateProlog3()

testFile6 = TestFile(250000, "database_updates_swi_43.pl", "p")
testFile6.GenerateProlog3()

testFile6 = TestFile(500000, "database_updates_swi_44.pl", "p")
testFile6.GenerateProlog3()

testFile6 = TestFile(1000000, "database_updates_swi_45.pl", "p")
testFile6.GenerateProlog3()


################################################################################
testFile16 = TestFile(50000, "database_updates_swi_51.pl", "p")
testFile16.GenerateProlog13()

testFile16 = TestFile(100000, "database_updates_swi_52.pl", "p")
testFile16.GenerateProlog13()

testFile16 = TestFile(250000, "database_updates_swi_53.pl", "p")
testFile16.GenerateProlog13()

testFile16 = TestFile(500000, "database_updates_swi_54.pl", "p")
testFile16.GenerateProlog13()

testFile16 = TestFile(1000000, "database_updates_swi_55.pl", "p")
testFile16.GenerateProlog13()


