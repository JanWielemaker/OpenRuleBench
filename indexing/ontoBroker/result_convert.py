import re, os

def parse1(infile):
    fin = open(infile, 'r')
    fout1= open('result.txt','w')
    curline = fin.readline()
    while curline:
        if (re.compile('../data/upper').search(curline) != None): 
            fout1.write(curline)
        elif re.compile('time:').search(curline) != None:  # cputime correct
            fout1.write(curline)
        curline = fin.readline()
    fin.close()
    fout1.close()
    return

parse1('raw_result.txt')

