import re
import string
import sys
import os

# test wheter input string starts with Capital or '_'
# If yes, return ?Var+str, otherwise return str
def capital(str):
    cap = re.compile('([A-Z]|_).*')
    if cap.match(str) != None:
        return '?var' + str
    else:
        return str

# input: a predicate string in XSB syntax, such as 'edge(a, b)'
# output: a predicate in jena triples, such as '(a edge b)'
def parsePred(predStr):
    global prednames
    pattern = re.compile('\w+')
    strList = pattern.findall(predStr)
    if len(strList) == 0:
        return ''
    pred = strList[0]
    args = strList[1:]
    arity = len(args)
    # can have at most 2 and at least one args
    if arity > 2:
        print 'The arity is more than 2, arity = ', arity
        sys.exit()
    elif arity == 0:
        print 'The arity is 0'
        sys.exit()
    # record prednames to table
    if pred in prednames:
        pass
    else:
        prednames.append(pred)
    # append args
    out = '(' + capital(args[0]) + ' ' + pred 
    if arity == 1:
        out = out + ' ' + nonexist + ')'
    else:
        out = out + ' ' + capital(args[1]) + ')'
    return out

#print parsePred('edge(X, a).')
#print parsePred('edge(123).')
#print 'testing of parsePred done'

# parse facts
def parseFact(parsedPredStr):
    pattern = re.compile('\w+')
    strList = pattern.findall(parsedPredStr)
    if len(strList) == 0:
        return ''
    pred = strList[0]
    args = strList[1:]
    arity = len(args)
    # can have at most 2 and at least one args
    if arity > 2:
        print 'The arity is more than 2, arity = ', arity
        sys.exit()
    elif arity == 0:
        print 'The arity is 0'
        sys.exit()
    # append args
    out = pred + '\n' + capital(args[0]) + '\n'
    if arity == 1:
        out = out + nonexist + '\n'
    else:
        out = out + capital(args[1]) + '\n'
    return out

#print parseFact('edge(X, a).')
#print parseFact('edge(123).')
#print 'testing of parseFact done'

#input: a string representing a rule
#output: rule definition in jena syntax
def parseRule(ruleCount, ruleStr):
    pattern = re.compile('\w+\s*\([^\)]*\)')
    predList = pattern.findall(ruleStr)
    #print 'whole predList:',  predList
    if len(predList) == 0:
        return []
    head = parsePred(predList[0])
    #print 'head:',  head
    #head is parsed
    
    #ruleDef1 is top-down
    ruleDef1 = '[rule' + str(ruleCount) + ':\n'
    ruleDef1 = ruleDef1 + '    ' + head + '\n'
    ruleDef1 = ruleDef1 + '    <-\n'
    ruleDef1 = ruleDef1 + '    ' + parsePred(predList[1])
    for p in predList[2:]:
        ruleDef1 = ruleDef1 + '\n    ' + parsePred(p)
    ruleDef1 = ruleDef1 + '\n]\n'
    #ruleDef2 is bottom-up
    ruleDef2 = '[rule' + str(ruleCount) + ':'
    for p in predList[1:]:
        ruleDef2 = ruleDef2 + '\n    ' + parsePred(p)
    ruleDef2 = ruleDef2 + '\n    ->\n    ' + head
    ruleDef2 = ruleDef2 + '\n]\n'
    return [ruleDef1,ruleDef2]

#prednames=[]

#print parseRule(0, 'q19(X) :- locatedin(X, Y),ot____nom22(Y).')
#print parseRule(1, 'hasvintageyear(Y, X) :- hasvintageyear_aux(Y, X).')
#print 'testing of parseRule done\n\n'
#print 'prednames: ', prednames

#processing data file
def process_data():
    fin  = open('wine.data', 'r')
    fout = open('wine_data.jena', 'w')
    curLine = fin.readline()
    while curLine:
        out = parseFact(curLine)
        if len(out) > 0:
            fout.write(out)
        curLine = fin.readline()
    fin.close()
    fout.close()
    print 'wine.data ==> wine_data.jena'
    return

#processing rule file
def process_rule():
    fin  = open('wine_test.raw','r')
    fout1 = open('wine_test.temp', 'w')
    fout2 = open('wine_test_bu.rules','w')
    ruleCount = 0
    curLine = fin.readline()
    while curLine:
        out = parseRule(ruleCount, curLine)
        if len(out) == 2:
            fout1.write(out[0])
            fout2.write(out[1])
        curLine = fin.readline()
        ruleCount = ruleCount + 1
    fin.close()
    fout1.close()
    fout2.close()
    #write table instructions
    fin  = open('wine_test.temp', 'r')
    fout = open('wine_test_td.rules', 'w')
    for p in prednames:
        fout.write('-> table(' + p + ').\n')
    curline = fin.readline()
    while curline:
        fout.write(curline)
        curline = fin.readline()
    fin.close()
    fout.close()
    os.remove('wine_test.temp')
    print 'wine_test.raw ==> wine_test_td.rules'
    print 'wine_test.raw ==> wine_test_bu.rules'
    return

prednames=[]
#nonexist='somethingnotexistatall'     # when no second arg, use this one
nonexist='something_notexist'
process_data()
process_rule()
