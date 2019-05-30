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
    global tempList
    pattern = re.compile('\w+\s*\([^\)]*\)')
    predList = pattern.findall(ruleStr)
    if len(predList) == 0:
        return ''
    parsedHead = parsePred(predList[0]) # head is parsed
    ruleDef = '(defrule ' + 'rule' + str(ruleCount) + '\n'
    for p in predList[1:]:
        curOut = parsePred(p)
        ruleDef = ruleDef + '    ' + curOut[0] + '\n'
        temp = curOut[1] + '\n'
        if temp in tempList:            # collect templates in rule bodies
            pass
        else:
            tempList.append(temp)
    ruleDef = ruleDef + '    =>\n'
    ruleDef = ruleDef + '    (assert ' + parsedHead[0] + ')\n)\n'
    # head template
    headtemp = parsedHead[1] + '\n'
    if headtemp in tempList:
        pass
    else:
        tempList.append(headtemp)
    return ruleDef

# usage
def usage():
    print 'usage:'
    print 'python join_convert.py xsb_rule_file jess_rule_file'
    return

# get command line args
def getArgs():
    args = []
    for arg in sys.argv[1:]:
        args.append(arg)
    if len(args) != 2:
        usage()
        sys.exit()
    return args

# process rule file
def process_rule():
    global ruleCount
    global files
    fin   = open(files[0], 'r')
    fout  = open(files[1], 'w')
    curline = fin.readline()
    while curline:
        rule = parseRule(ruleCount, curline)
        if len(rule) != 0:
            if rule in ruleList:
                pass
            else:
                ruleList.append(rule)
            ruleCount = ruleCount + 1
        curline = fin.readline()
    """
    if a template is not defined, then there will be error when loadind data, so
    all templates are put into join_template.raw
    # write results into outfile
    for temp in tempList:
        fout.write(temp)
    fout.write('\n')
    """
    for rule in ruleList:
        fout.write(rule)
    fin.close()
    fout.close()
    print files[0], ' ==> ', files[1]

ruleCount = 0
ruleList = []
tempList = []
files = getArgs()

process_rule()
