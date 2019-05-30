import re
import os

def parse1(originalFile,infile,outfile):
    fin = open(infile, 'r')
    fout1= open(outfile,'a')
    curline = fin.readline()
    fout1.write(originalFile+'\n')
    flag=0
    while curline:
        if re.compile('skipSendingAnswers').search(curline) != None:
            cputime = re.compile('\t\d+\t').findall(curline)
            cputime = float(cputime[0]) * 0.001
            fout1.write('computing cputime: ' + str(cputime) + '\n')
            fout1.write('computing walltime: ' + str(cputime) + '\n')
            flag = 1
        elif re.compile('computing cputime: timeout').search(curline) != None:
            fout1.write('computing cputime: timeout \n')
            fout1.write('computing walltime: timeout \n')
            flag = 1
        curline = fin.readline()
    if flag == 0:
        fout1.write('computing cputime: \n')
        fout1.write('computing walltime: \n')
    fin.close()
    fout1.close()
    return

if os.path.exists('win_result.txt'):
    os.remove('win_result.txt')
parse1('../data/win_upper50000_ontoBroker.ontoBroker','win_nonwin_cycle_01.xml_results.txt','win_result.txt')
parse1('../data/win_upper100000_ontoBroker.ontoBroker','win_nonwin_cycle_02.xml_results.txt','win_result.txt')
parse1('../data/win_upper250000_ontoBroker.ontoBroker','win_nonwin_cycle_03.xml_results.txt','win_result.txt')
parse1('../data/win_upper500000_ontoBroker.ontoBroker','win_nonwin_cycle_04.xml_results.txt','win_result.txt')
parse1('../data/win_upper1000000_ontoBroker.ontoBroker','win_nonwin_cycle_05.xml_results.txt','win_result.txt')

if os.path.exists('magicset_result.txt'):
    os.remove('magicset_result.txt')
parse1('../data/ms_d1000_relsize10000_ontoBroker.ontoBroker','magicset_01.xml_results.txt','magicset_result.txt')
parse1('../data/ms_d1000_relsize50000_ontoBroker.ontoBroker','magicset_02.xml_results.txt','magicset_result.txt')
parse1('../data/ms_d1000_relsize250000_ontoBroker.ontoBroker','magicset_03.xml_results.txt','magicset_result.txt')
parse1('../data/ms_d5000_relsize100000_ontoBroker.ontoBroker','magicset_04.xml_results.txt','magicset_result.txt')
parse1('../data/ms_d5000_relsize500000_ontoBroker.ontoBroker','magicset_05.xml_results.txt','magicset_result.txt')
