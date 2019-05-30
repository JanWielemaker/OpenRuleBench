import re
import os

def parse1(infile):
    fin = open(infile, 'r')
    if os.path.exists('result.txt'):
        os.remove('result.txt')
    fout1= open('result.txt','w')
    filename_p = re.compile('mondial.xml')
    query_pattern  = re.compile('skipSendingAnswers')
    walltime_p = re.compile('real')
    number_p   = re.compile('\t\d+\t')
    curline = fin.readline()
    flag=0
    while curline:
        #fout1.write(curline+'\n')
        if (re.compile('computing cputime: timeout').search(curline) != None):
            fout1.write('computing cputime: timeout\n')
            fout1.write('computing walltime: timeout\n')
            flag=1
        if (filename_p.search(curline) != None) and (flag==0):  # filename 
            filename = filename_p.findall(curline)
            #fout1.write(filename[0]+'\n')
            fout1.write('loading cputime: 0.000\n')
            fout1.write('loading walltime: 0.000\n')
            flag=1
        if (filename_p.search(curline) != None) and (flag==1):  # filename 
            filename = filename_p.findall(curline)
            #fout1.write(filename[0]+'\n')
            flag=0
        elif query_pattern.search(curline) != None:  # cputime
            cputime = number_p.findall(curline)
            cputime = float(cputime[0]) * 0.001
            fout1.write('computing cputime: ' + str(cputime) + '\n')
            fout1.write('computing walltime: ' + str(cputime) + '\n')
        curline = fin.readline()
    fin.close()
    fout1.close()
    return

parse1('mondial.xml_results.txt')

