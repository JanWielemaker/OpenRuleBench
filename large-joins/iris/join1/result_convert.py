import re, os, sys

def parse1(infile):
    fin = open(infile, 'r')
    fout1= open(outfile,'a')
    curline = fin.readline()
    flag = 0
    while curline:
        if (re.compile('computing cputime: timeout').search(curline) != None): 
            fout1.write('computing cputime: timeout\n')
            fout1.write('computing walltime: timeout\n')
            flag = 1
        elif re.compile('Query:').search(curline) != None:  
            cputime = re.compile('\d+').findall(curline)
            cputime = float(cputime[1]) * 0.001
            fout1.write('computing cputime: ' + str(cputime) + '\n')
            fout1.write('computing walltime: ' + str(cputime) + '\n')
            flag = 1
        curline = fin.readline()
    if (flag != 1): # no time was found or some error was encounted
        fout1.write('computing cputime: \n')
        fout1.write('computing walltime: \n')
    fin.close()
    fout1.close()
    return

outfile = sys.argv[1]
parse1('raw_result.txt')

