import re
import sys
import string

def cap(str):
    return str[0] in string.uppercase

def parsePred(parsedP, bodyargs):
    ruleDef = 'DataClass(name == "' + parsedP[0] + '", '
    newbodyargs = bodyargs
    if len(parsedP) == 2:
        arg = parsedP[1]
        if cap(arg):         #the first arg is a variable
            if (string.lower(arg)) in newbodyargs:     # the arg is seen before
                ruleDef += 'first == ' + string.lower(arg) + ')\n'
            else:   # the arg is not seen before
                ruleDef += string.lower(arg) + ' : first)\n'
                newbodyargs.append(string.lower(arg))
        else:               #the first arg is constant
            ruleDef += 'first == "' + arg + '")\n'
    elif len(parsedP) == 3:
        arg1 = parsedP[1]
        arg2 = parsedP[2]
        if cap(arg1):         #the first arg is a variable
            if (string.lower(arg1)) in newbodyargs:     # the arg is seen before
                ruleDef += 'first == ' + string.lower(arg1) + ','
            else:   # the arg is not seen before
                ruleDef += string.lower(arg1) + ' : first, '
                newbodyargs.append(string.lower(arg1))
        else:               #the first arg is constant
            ruleDef += 'first == "' + arg1 + '", '
        # handling arg2
        if cap(arg2):         #the first arg is a variable
            if (string.lower(arg2)) in newbodyargs:     # the arg is seen before
                ruleDef += 'second == ' + string.lower(arg2) + ')\n'
            else:   # the arg is not seen before
                ruleDef += string.lower(arg2) + ' : second)\n'
                newbodyargs.append(string.lower(arg2))
        else:               #the first arg is constant
            ruleDef += 'second == "' + arg2 + '"\n'
    else:
        print 'arity > 2, error'
        print 'current predicate:', parsedP
        sys.exit()
    return [ruleDef, newbodyargs]
    
# input: a string represent a rule
# output: defined predicate template, drools definition
def parseRule(ruleCount, ruleStr):
    pred_p = re.compile('\w+\s*\([^\)]*\)')
    word_p = re.compile('\w+')
    predicates = pred_p.findall(ruleStr)
    #print 'whole predicates:', predicates
    if len(predicates) == 0:
        return ''
    head = predicates[0]
    body = predicates[1:]
    parsedHead = word_p.findall(head)
    #print 'parseHead:', parsedHead
    #head is parsed
    #bodyargs to collect seen variables
    bodyargs = []
    ruleDef = 'rule "rule' + str(ruleCount) + '"\n'
    ruleDef += '    when\n'
    for i in range(len(body)):
        p = body[i]
        parsedP = word_p.findall(p)
        parsedPred = parsePred(parsedP, bodyargs)
        bodyargs = parsedPred[1]
        ruleDef += '        ' + parsedPred[0]
    # body definition done, handling head
    parsedHeadL = parsePred(parsedHead, bodyargs)
    ruleDef += '        not ' + parsedHeadL[0]
    ruleDef += '    then\n'
    ruleDef += '        insert(new DataClass("' + parsedHead[0] + '"'
    for i in parsedHead[1:]:
        if cap(i):
            ruleDef += ', ' + string.lower(i)
        else:
            ruleDef += ', "' + i + '"'
    if len(parsedHead) == 2:
        ruleDef += ', ""'
    ruleDef += '));\n'
    ruleDef += 'end\n\n'
    return ruleDef

def convert(infile, outfile):
    try:
        fin = open(infile, 'r')
        fout= open(outfile,'w')
    except IOError:
        print 'File:', infile, 'does not exist, exiting ...'
        sys.exit()
    fout.write('package tests;\n')
    fout.write('import tests.Wine.DataClass;\n\n')
    curline = fin.readline()
    count = 0
    while curline:
        ruleDef = parseRule(count, curline)
        if len(ruleDef) == 0:
            pass
        else:
            fout.write(ruleDef)
            count += 1
        curline = fin.readline()
    fout.write('query "selectQuery"\n')
    fout.write('    data : DataClass(name == "californiawine")\n')
    fout.write('end\n')
    fin.close()
    fout.close()
    return

convert('wine_test.raw', 'wine.drl')
