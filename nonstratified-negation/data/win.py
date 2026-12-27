################################################################################
# Generate testfiles for win/nonwin example                                   
#
# Generate two files as described in python/ directory
################################################################################
import sys

# get the system List
sysList = []
for arg in sys.argv[1:]:
    sysList.append(arg)

if len(sysList) == 0:
    sys.exit()

class TestFile:
    def __init__(self, _upperBound, _filename, _predicateName):
        self.upperBound = _upperBound
        self.filename = _filename
        self.predicateName = _predicateName

    def GenerateProlog(self, syslist):
        for sys in syslist:
            if sys == 'xsb':
                file = self.filename + '_xsb.P'
                fout = open(file, 'w')
                for i in range(self.upperBound - 1):
                    fout.write(self.predicateName+"("+str(i+1)+","+str(i+2)+").\n")
                fout.write(self.predicateName+"("+str(self.upperBound)+","+str(1)+").\n")
                fout.close()
                print("    generated: ", file)
            elif sys in ['dlv', 'ontoBroker', 'prova']:
                file = self.filename + '_' + sys + '.' + sys
                fout = open(file, 'w')
                for i in range(self.upperBound - 1):
                    fout.write(self.predicateName+"("+str(i+1)+","+str(i+2)+").\n")
                fout.write(self.predicateName+"("+str(self.upperBound)+","+str(1)+").\n")
                fout.close()
                print("    generated: ", file)
            else:
                print('system: ', sys, ' is unknown')

filenamePrefix = 'win_upper'
sizes = [50000, 100000, 250000, 500000, 1000000]
for i in range(len(sizes)):
    testFile = TestFile(sizes[i], filenamePrefix + str(sizes[i]), "move")
    testFile.GenerateProlog(sysList)
