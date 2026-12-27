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


testFile1 = TestFile(50000, "database_updates_xsb_01.P", "p")
testFile1.GenerateProlog1()

testFile1 = TestFile(100000, "database_updates_xsb_02.P", "p")
testFile1.GenerateProlog1()

testFile1 = TestFile(250000, "database_updates_xsb_03.P", "p")
testFile1.GenerateProlog1()

testFile1 = TestFile(500000, "database_updates_xsb_04.P", "p")
testFile1.GenerateProlog1()

testFile1 = TestFile(1000000, "database_updates_xsb_05.P", "p")
testFile1.GenerateProlog1()


################################################################################
testFile11 = TestFile(50000, "database_updates_xsb_11.P", "p")
testFile11.GenerateProlog11()

testFile11 = TestFile(100000, "database_updates_xsb_12.P", "p")
testFile11.GenerateProlog11()

testFile11 = TestFile(250000, "database_updates_xsb_13.P", "p")
testFile11.GenerateProlog11()

testFile11 = TestFile(500000, "database_updates_xsb_14.P", "p")
testFile11.GenerateProlog11()

testFile11 = TestFile(1000000, "database_updates_xsb_15.P", "p")
testFile11.GenerateProlog11()


################################################################################
testFile2 = TestFile(50000, "database_updates_xsb_21.P", "p")
testFile2.GenerateProlog2()

testFile2 = TestFile(100000, "database_updates_xsb_22.P", "p")
testFile2.GenerateProlog2()

testFile2 = TestFile(250000, "database_updates_xsb_23.P", "p")
testFile2.GenerateProlog2()

testFile2 = TestFile(500000, "database_updates_xsb_24.P", "p")
testFile2.GenerateProlog2()

testFile2 = TestFile(1000000, "database_updates_xsb_25.P", "p")
testFile2.GenerateProlog2()


################################################################################
testFile12 = TestFile(50000, "database_updates_xsb_31.P", "p")
testFile12.GenerateProlog12()

testFile12 = TestFile(100000, "database_updates_xsb_32.P", "p")
testFile12.GenerateProlog12()

testFile12 = TestFile(250000, "database_updates_xsb_33.P", "p")
testFile12.GenerateProlog12()

testFile12 = TestFile(500000, "database_updates_xsb_34.P", "p")
testFile12.GenerateProlog12()

testFile12 = TestFile(1000000, "database_updates_xsb_35.P", "p")
testFile12.GenerateProlog12()


################################################################################
testFile6 = TestFile(50000, "database_updates_xsb_41.P", "p")
testFile6.GenerateProlog3()

testFile6 = TestFile(100000, "database_updates_xsb_42.P", "p")
testFile6.GenerateProlog3()

testFile6 = TestFile(250000, "database_updates_xsb_43.P", "p")
testFile6.GenerateProlog3()

testFile6 = TestFile(500000, "database_updates_xsb_44.P", "p")
testFile6.GenerateProlog3()

testFile6 = TestFile(1000000, "database_updates_xsb_45.P", "p")
testFile6.GenerateProlog3()


################################################################################
testFile16 = TestFile(50000, "database_updates_xsb_51.P", "p")
testFile16.GenerateProlog13()

testFile16 = TestFile(100000, "database_updates_xsb_52.P", "p")
testFile16.GenerateProlog13()

testFile16 = TestFile(250000, "database_updates_xsb_53.P", "p")
testFile16.GenerateProlog13()

testFile16 = TestFile(500000, "database_updates_xsb_54.P", "p")
testFile16.GenerateProlog13()

testFile16 = TestFile(1000000, "database_updates_xsb_55.P", "p")
testFile16.GenerateProlog13()


