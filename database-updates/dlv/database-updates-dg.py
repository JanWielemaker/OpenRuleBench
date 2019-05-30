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
        print _filename, " is generated\n"

    def GenerateProlog2(self):
        _filename = self.filename
        fout = open(_filename, 'w')
        for i in range(self.upperBound):
            fout.write(self.predicateName+"(string"+ str(i+1) + ").\n")
        fout.close()
        print _filename, " is generated\n"

    def GenerateProlog3(self):
        _filename = self.filename
        fout = open(_filename, 'w')
        for i in range(self.upperBound):
            fout.write(self.predicateName+"("+ str(i+1) + ",string" + str(i+1) + ").\n")
            fout.write(self.predicateName+"(string"+ str(i+1) + "," + str(i+1) + ").\n")
        fout.close()
        print _filename, " is generated\n"


testFile1 = TestFile(50000, "database_updates_dlv_01.dlv", "p")
testFile1.GenerateProlog1()

testFile1 = TestFile(100000, "database_updates_dlv_02.dlv", "p")
testFile1.GenerateProlog1()

testFile1 = TestFile(250000, "database_updates_dlv_03.dlv", "p")
testFile1.GenerateProlog1()

testFile1 = TestFile(500000, "database_updates_dlv_04.dlv", "p")
testFile1.GenerateProlog1()

testFile1 = TestFile(1000000, "database_updates_dlv_05.dlv", "p")
testFile1.GenerateProlog1()


################################################################################
testFile2 = TestFile(50000, "database_updates_dlv_21.dlv", "p")
testFile2.GenerateProlog2()

testFile2 = TestFile(100000, "database_updates_dlv_22.dlv", "p")
testFile2.GenerateProlog2()

testFile2 = TestFile(250000, "database_updates_dlv_23.dlv", "p")
testFile2.GenerateProlog2()

testFile2 = TestFile(500000, "database_updates_dlv_24.dlv", "p")
testFile2.GenerateProlog2()

testFile2 = TestFile(1000000, "database_updates_dlv_25.dlv", "p")
testFile2.GenerateProlog2()


################################################################################
testFile6 = TestFile(50000, "database_updates_dlv_41.dlv", "p")
testFile6.GenerateProlog3()

testFile6 = TestFile(100000, "database_updates_dlv_42.dlv", "p")
testFile6.GenerateProlog3()

testFile6 = TestFile(250000, "database_updates_dlv_43.dlv", "p")
testFile6.GenerateProlog3()

testFile6 = TestFile(500000, "database_updates_dlv_44.dlv", "p")
testFile6.GenerateProlog3()

testFile6 = TestFile(1000000, "database_updates_dlv_45.dlv", "p")
testFile6.GenerateProlog3()

