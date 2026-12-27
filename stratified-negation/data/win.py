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

    def GenerateProlog(self, systemList):
        for sys in systemList:
            if sys in ['xsb', 'yap', 'dlv', 'swi']:
                file = self.filename + '_' + sys
                if sys == 'xsb':
                    file += '.P'
                elif sys == 'yap':
                    file += '.pl'
                elif sys == 'swi':
                    file += '.pl'
                else:
                    file += '.' + sys
                fout = open(file, 'w')
                for i in range(self.upperBound):
                    fout.write(self.predicateName+"("+str(i+1)+","+str(2*i+2)+").\n")
                    fout.write(self.predicateName+"("+str(i+1)+","+str(2*i+3)+").\n")
                fout.close()
                print('    generated: ' + file)
            elif sys == 'jess':
                file = self.filename + '_' + sys + '.jess'
                fout = open(file, 'w')
                for i in range(self.upperBound):
                    fout.write("(" + self.predicateName+" (cur "+str(i+1)+") (next "+str(2*i+2)+"))\n")
                    fout.write("(" + self.predicateName+" (cur "+str(i+1)+") (next "+str(2*i+3)+"))\n")
                fout.close()
                print('    generated: ' + file)
            elif sys == 'drools':
                file = self.filename + '_' + sys + '.drools'
                fout = open(file, 'w')
                for i in range(self.upperBound):
                    fout.write(self.predicateName+"\n"+str(i+1)+"\n"+str(2*i+2)+"\n")
                    fout.write(self.predicateName+"\n"+str(i+1)+"\n"+str(2*i+3)+"\n")
                fout.close()
                print('    generated: ' + file)
            elif sys in ['ontoBroker']:
                file = self.filename + '_' + sys + '.ontoBroker'
                fout = open(file, 'w')
                for i in range(self.upperBound):
                    fout.write(self.predicateName+"("+str(i+1)+","+str(2*i+2)+").\n")
                    fout.write(self.predicateName+"("+str(i+1)+","+str(2*i+3)+").\n")
                fout.close()
                print('    generated: ' + file)
            elif sys in ['prova']:
                file = self.filename + '_' + sys + '.prova'
                fout = open(file, 'w')
                for i in range(self.upperBound):
                    fout.write(self.predicateName+"("+str(i+1)+","+str(2*i+2)+").\n")
                    fout.write(self.predicateName+"("+str(i+1)+","+str(2*i+3)+").\n")
                fout.close()
                print('    generated: ' + file)

filenamePrefix = 'win_upper'
sizes = [50000, 100000, 250000, 500000, 1000000]
for i in range(len(sizes)):
    testFile = TestFile(sizes[i], filenamePrefix + str(sizes[i]), "move")
    testFile.GenerateProlog(sysList)
