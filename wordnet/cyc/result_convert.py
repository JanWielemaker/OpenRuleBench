import re, os, sys

def parse1():
    fin = open(infile, 'r')
    fout1= open(outfile,'a')
    curline = fin.readline()
    flag = 0
    computation_time = 0
    loading_time = 0
    while curline:
        if (re.compile('computing cputime: timeout').search(curline) != None): 
            fout1.write('loading time:\ntimeout\n')
            fout1.write('computing time:\ntimeout\n')
            flag = 1
        elif re.compile('ThePrototypicalnode-Typ').search(curline) != None:  
            computation_time = re.compile('\d+\.\d+').findall(curline)
            computation_time = float(computation_time[0])
            flag = 1
        elif re.compile('Time: ').search(curline) != None:  
            total_time = re.compile('\d+\.\d+').findall(curline)
            if len(total_time) > 0:
                total_time = float(total_time[0])
                loading_time = total_time - computation_time
        curline = fin.readline()
    if (flag == 0):
        fout1.write('loading time:\nerror\ncomputing time:\nerror\n') # no time was found or some error was encounted
    else:
        fout1.write('loading time:\n' + str(loading_time) + '\n')
        fout1.write('computing time:\n' + str(computation_time) + '\n')
    fin.close()
    fout1.close()
    return

infile = sys.argv[1]
outfile = sys.argv[2]
parse1()

