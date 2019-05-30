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
            fout.write("yapTable1("+ str(i+1) + ").\n")
        fout.close()
        print _filename, " is generated\n"

    def GenerateProlog2(self):
        _filename = self.filename
        fout = open(_filename, 'w')
        for i in range(self.upperBound):
            fout.write("yapTable1(string"+ str(i+1) + ").\n")
        fout.close()
        print _filename, " is generated\n"

    def GenerateProlog3(self):
        _filename = self.filename
        fout = open(_filename, 'w')
        for i in range(self.upperBound):
            fout.write("yapTable2("+ str(i+1) + ",string" + str(i+1) + ").\n")
            fout.write("yapTable2(string"+ str(i+1) + "," + str(i+1) + ").\n")
        fout.close()
        print _filename, " is generated\n"

testFile1 = TestFile(50000, "database_updates_yap_01.pl", "p")
testFile1.GenerateProlog1()

testFile1 = TestFile(100000, "database_updates_yap_02.pl", "p")
testFile1.GenerateProlog1()

testFile1 = TestFile(250000, "database_updates_yap_03.pl", "p")
testFile1.GenerateProlog1()

testFile1 = TestFile(500000, "database_updates_yap_04.pl", "p")
testFile1.GenerateProlog1()

testFile1 = TestFile(1000000, "database_updates_yap_05.pl", "p")
testFile1.GenerateProlog1()

################################################################################
testFile2 = TestFile(50000, "database_updates_yap_21.pl", "p")
testFile2.GenerateProlog2()

testFile2 = TestFile(100000, "database_updates_yap_22.pl", "p")
testFile2.GenerateProlog2()

testFile2 = TestFile(250000, "database_updates_yap_23.pl", "p")
testFile2.GenerateProlog2()

testFile2 = TestFile(500000, "database_updates_yap_24.pl", "p")
testFile2.GenerateProlog2()

testFile2 = TestFile(1000000, "database_updates_yap_25.pl", "p")
testFile2.GenerateProlog2()

################################################################################
testFile6 = TestFile(50000, "database_updates_yap_41.pl", "p")
testFile6.GenerateProlog3()

testFile6 = TestFile(100000, "database_updates_yap_42.pl", "p")
testFile6.GenerateProlog3()

testFile6 = TestFile(250000, "database_updates_yap_43.pl", "p")
testFile6.GenerateProlog3()

testFile6 = TestFile(500000, "database_updates_yap_44.pl", "p")
testFile6.GenerateProlog3()

testFile6 = TestFile(1000000, "database_updates_yap_45.pl", "p")
testFile6.GenerateProlog3()
