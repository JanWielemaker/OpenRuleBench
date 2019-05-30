import re
import string

# input: a string representing a predicate, such as edge(a, b)
# output: a list. out[0] = translated pred, such as (edge (slot0 a) (slot1 b))
#                 out[1] = deftemplate, such as (deftemplate (slot slot0) (slot slot1))
def parsePred(predStr):
    predStrList = string.split(predStr, '(')
    if len(predStrList) < 2:
        return []
    head = predStrList[0]
    #print 'head = ' + head
    #print predStrList[1]
    splittedBody = string.split(predStrList[1], ',')
    #print 'splittedBody:'
    #print splittedBody
    arity = len(splittedBody)
    lastBodyElemL = string.split(splittedBody[arity - 1], ')')
    lastBodyElem = lastBodyElemL[0]
    #print 'lastBodyElem = ' + lastBodyElem
    bodyList = splittedBody[0:arity-1]
    bodyList[arity-1:arity-1] = [lastBodyElem]
    strList = [head]
    strList[1:1] = bodyList
    #print 'strList:'
    #print strList
    #remove spaces of each string
    strList1 = []
    for i in range(len(strList)):
        strList1[i:i] = [string.replace(strList[i],' ','')]
    strList = strList1
    #print 'strList with no space:'
    #print strList
    out = '(' + strList[0]      #predicate name
    out1= '(deftemplate ' + strList[0]
    argList = strList[1:]
    var = re.compile('([A-Z]|_).*')
    for i in range(arity):
        out = out + ' (slot' + str(i) + ' ' + argList[i] + ')'
        out1= out1+ ' (slot slot' + str(i) + ')'
    out = out + ')'
    out1= out1+ ')'
    outList = [out, out1]
    return outList

#print parsePred("city('Boliqueime d','pt','Algarve',4470.0,-8.14,37.13).")

#processing data file
fin  = open('mondial.data', 'r')
fout = open('mondial_data.clp', 'w')

tempList = []

curLine = fin.readline()
while curLine:
    out = parsePred(curLine)
    if len(out) == 2:
        data = out[0] + '\n'
        temp = out[1] + '\n'
        fout.write(data)
        if temp in tempList:
            pass
        else:
            tempList.append(temp)
    curLine = fin.readline()

fin.close()
fout.close()

#print 'tempList:'
#print tempList
fin2 = open('mondial_test.raw','r')
fout2= open('mondial_test.clp', 'w')
for t in tempList:
    fout2.write(t+'\n')

curLine = fin2.readline()
while curLine:
    fout2.write(curLine)
    curLine = fin2.readline()

fin2.close()
fout2.close()
