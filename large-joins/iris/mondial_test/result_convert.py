import re, os

def parse1(infile):
    fin = open(infile, 'r')
    fout1= open('result.txt','w')
    curline = fin.readline()
    while curline:
        if (re.compile('computing cputime: timeout').search(curline) != None): 
            fout1.write('loading cputime: timeout\n')
            fout1.write('loading walltime: timeout\n')
            fout1.write('computing cputime: timeout\n')
            fout1.write('computing walltime: timeout\n')
        elif re.compile('Init time:').search(curline) != None: 
            loadtime = re.compile('\d+').findall(curline)
            loadtime = float(loadtime[0]) * 0.001
            fout1.write('loading cputime: ' + str(loadtime) + '\n')
            fout1.write('loading walltime: ' + str(loadtime) + '\n')
        elif re.compile('Query:').search(curline) != None:  
            cputime = re.compile('\d+').findall(curline)
            cputime = float(cputime[1]) * 0.001
            fout1.write('computing cputime: ' + str(cputime) + '\n')
            fout1.write('computing walltime: ' + str(cputime) + '\n')
        curline = fin.readline()
    fin.close()
    fout1.close()
    return

parse1('raw_result.txt')

