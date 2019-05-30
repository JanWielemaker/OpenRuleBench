import re
import os

def parse1(infile):
    fin = open(infile, 'r')
    fout1= open('wine_result.txt','w')
    flag=0
    fout1.write('loading cputime: 0.000\n')
    fout1.write('loading walltime: 0.000\n')
    curline = fin.readline()
    while curline:
        if (re.compile('skipSendingAnswers').search(curline) != None):  # cputime
            cputime = re.compile('\t\d+\t').findall(curline)
            cputime = float(cputime[0]) * 0.001
            fout1.write('computing cputime: ' + str(cputime) + '\n')
            fout1.write('computing walltime: ' + str(cputime) + '\n')
            flag = 1
        elif (re.compile('computing cputime: timeout').search(curline) != None):
            fout1.write('computing cputime: timeout\n')
            fout1.write('computing walltime: timeout\n')
            flag = 1
        curline = fin.readline()
    if (flag == 0):
        fout1.write('computing cputime: \n')
        fout1.write('computing walltime: \n')
    fin.close()
    fout1.close()
    return

parse1('wine_01.xml_results.txt')

