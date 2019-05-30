import re, os, sys

def parse1():
    fin = open(infile, 'r')
    fout1= open(outfile,'w')
    curline = fin.readline()
    flag = 0
    while curline:
        if (re.compile('computing cputime: timeout').search(curline) != None): 
            fout1.write('computing cputime: timeout\n')
            fout1.write('computing walltime: timeout\n')
            flag = 1
        elif re.compile('ThePrototypicalnode-Typ').search(curline) != None:  
            cputime = re.compile('\d+').findall(curline)
            fout1.write('computing cputime: ' + cputime[2] + '.' + cputime[3] + '\n')
            fout1.write('computing walltime: ' + cputime[2] + '.' + cputime[3] + '\n')
            flag = 1
        curline = fin.readline()
    if (flag == 0):
        fout1.write('computing cputime: \ncomputing walltime: \n') # no time was found or some error was encounted
    fin.close()
    fout1.close()
    return

infile = sys.argv[1]
outfile = sys.argv[2]
parse1()

