import re
import sys

# input: a string representing a predicate, such as edge(a, b)
# output: a list. out[0] = translated pred, such as (edge (slot0 a) (slot1 b))
#                 out[1] = deftemplate, such as (deftemplate (slot slot0) (slot slot1))
def parsePred(predStr):
    pattern = re.compile('\w+')
    strList = pattern.findall(predStr)
    if len(strList) == 0:
        return []
    out = '(' + strList[0]      #predicate name
    out1= '(deftemplate ' + strList[0]
    argList = strList[1:]
    arity = len(argList)
    var = re.compile('([A-Z]|_).*')
    for i in range(arity):
        out = out + ' (slot' + str(i) + ' '
        if var.match(argList[i]) == None:
            out = out + argList[i] + ')'
        else:
            out = out + '?var' + argList[i] + ')'
        out1= out1+ ' (slot slot' + str(i) + ')'
    out = out + ')'
    out1= out1+ ')'
    outList = [out, out1]
    return outList


# input: a string represent a rule
# output: defined predicate template, jess rule definition
def parseRule(ruleCount, ruleStr):
    pattern = re.compile('\w+\s*\([^\)]*\)')
    predList = pattern.findall(ruleStr)
    #print 'whole predList:'
    #print predList
    if len(predList) == 0:
        return []
    parsedHead = parsePred(predList[0])
    #print 'parseHead:'
    #print parsedHead
    #head is parsed
    ruleDef = '(defrule ' + 'rule' + str(ruleCount) + '\n'
    for p in predList[1:]:
        curOut = parsePred(p)
        ruleDef = ruleDef + '    ' + curOut[0] + '\n'
    ruleDef = ruleDef + '    =>\n'
    ruleDef = ruleDef + '    (assert ' + parsedHead[0] + ')\n)\n'
    #print 'defined template:'
    #print parsedHead[1]
    #print 'rule:'
    #print ruleDef
    outList = [parsedHead[1], ruleDef]
    return outList

"""
parsedRule = parseRule(0, 'q19(X) :- locatedin(X, Y),ot____nom22(Y).')
print 'defined template:'
print parsedRule[0]
print 'rule:'
print parsedRule[1]
print 'testing done'
"""

def usage():
    print 'usage:'
    print 'python xsb2jess_fact.py xsb_fact_file jess_fact_file xsb_rule_file jess_rule_file'
    return

# get command line args
def getArgs():
    args = []
    for arg in sys.argv[1:]:
        args.append(arg)
    if len(args) != 4:
        usage()
        sys.exit()
    return args

# process fact file
def process_fact():
    global files
    fin  = open(files[0], 'r')
    fout = open(files[1], 'a')
    curline = fin.readline()
    while curline:
        out = parsePred(curline)
        if len(out) == 2:
            fact = out[0] + '\n'
            temp = out[1] + '\n'
            fout.write(fact)
            if temp in tempList:
                pass
            else:
                tempList.append(temp)
        curline = fin.readline()
    fin.close()
    fout.close()
    print files[0], ' ==> ', files[1]
    return

# process rule file
def process_rule():
    global ruleCount
    global files
    fin   = open(files[2], 'r')
    fout  = open(files[3], 'a')
    curline = fin.readline()
    while curline:
        out = parseRule(ruleCount, curline)
        if len(out) == 2:
            temp = out[0] + '\n'
            rule = out[1]
            if temp in tempList:
                pass
            else:
                tempList.append(temp)
            if rule in ruleList:
                pass
            else:
                ruleList.append(rule)
            ruleCount = ruleCount + 1
        curline = fin.readline()
    # write results into outfile
    for temp in tempList:
        fout.write(temp)
    fout.write('\n')
    for rule in ruleList:
        fout.write(rule)
    fin.close()
    fout.close()
    print files[2], ' ==> ', files[3]

ruleCount = 0
ruleList = []
tempList = []
files = getArgs()

process_fact()
process_rule()
