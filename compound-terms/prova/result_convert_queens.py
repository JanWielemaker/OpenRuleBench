import re, os

def parse1(infile):
    fin = open(infile, 'r')
    fout1= open('queens_result.txt','w')
    flag = 0
    curline = fin.readline()
    while curline:
        if (re.compile('queens: \d+').search(curline) != None): 
            if (flag==1):# no result or timeout was encounted between 2 files, then this is an error
                fout1.write('computing cputime: \n') # empty is used when an error was encounted
                fout1.write('computing walltime: \n')
            steps = re.compile('\d+').findall(curline)
            fout1.write('queens: '+steps[0]+'\n')
            flag = 1
        elif (re.compile('computing walltime: timeout').search(curline) != None) and (flag==1): # timeout
            fout1.write('computing cputime: timeout\n')
            fout1.write('computing walltime: timeout\n')
            flag = 0
        elif re.compile('computing walltime: ').search(curline) != None:  # cputime correct
            cputime = re.compile('\d+[.\d+]*').findall(curline)
            cputime = float(cputime[1]) * 0.001
            fout1.write('computing cputime: ' + str(cputime) + '\n')
            fout1.write('computing walltime: ' + str(cputime) + '\n')
            flag = 0
        curline = fin.readline()
    if (flag==1):# no result or timeout was encounted after file, then this is an error
        fout1.write('computing cputime: \n') # empty is used when an error was encounted
        fout1.write('computing walltime: \n')    
    fin.close()
    fout1.close()
    return

parse1('queens_result_raw.txt')

