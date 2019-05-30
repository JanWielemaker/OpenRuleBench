import re
import string
import sys
import os
import shutil

# nonexist='something_notexits'

# input: a predicate string in XSB syntax, such as 'edge(a, b)'
# output: a predicate in jena triples, such as '(a edge b)'
def parsePred(predStr):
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
    # append args
    out = string.lower(args[0]) + ' <j.0:' + pred + '> '
    if arity == 1:
        out = out + '"' + nonexist + '"'
    else:
        out = out + string.lower(args[1])
    return out

#print parsePred('edge(X, a).')
#print parsePred('edge(X).')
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
    out = pred + '\n' + args[0] + '\n'
    if arity == 1:
        out = out + nonexist + '\n'
    else:
        out = out + args[1] + '\n'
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
        return ''
    head = parsePred(predList[0])
    #print 'head:',  head
    #head is parsed
    ruleDef = 'Id: rule' + str(ruleCount) + '\n'
    for p in predList[1:]:      # body
        ruleDef = ruleDef + '    ' + parsePred(p) + '\n'
    ruleDef = ruleDef + '    --------------------\n'
    ruleDef = ruleDef + '    ' + head + '\n\n'
    return ruleDef

#print parseRule(0, 'q19(X) :- locatedin(X, Y),ot____nom22(Y).')
#print parseRule(1, 'hasvintageyear(Y, X) :- hasvintageyear_aux(Y, X).')
#print 'testing of parseRule done\n\n'

#processing data file
def process_data():
    fin  = open('wine.data', 'r')
    fout = open('wine_data.owlim', 'w')
    curLine = fin.readline()
    while curLine:
        out = parseFact(curLine)
        if len(out) > 0:
            fout.write(out)
        curLine = fin.readline()
    fin.close()
    fout.close()
    print 'wine.data ==> wine_data.owlim'
    return

#processing rule file
def process_rule():
    # readin template
    shutil.copyfile('wine_rule_template.pie', 'wine_test.pie')

    fin  = open('wine_test.raw','r')
    fout = open('wine_test.pie','a')

    # process the rule file
    ruleCount = 0
    curLine = fin.readline()
    while curLine:
        out = parseRule(ruleCount, curLine)
        if len(out) > 0:
            fout.write(out)
            ruleCount = ruleCount + 1
        curLine = fin.readline()

    # write end of rules '}'
    fout.write('}\n')
    fin.close()
    fout.close()
    print 'wine_test.raw ==> wine_test.pie'
    return

#nonexist='somethingnotexistatall'     # when no second arg, use this one
nonexist='something_notexits'
process_data()
process_rule()

