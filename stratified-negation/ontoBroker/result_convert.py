import re
import os

def parse1(originalFile,infile,outfile,position):
    fin = open(infile, 'r')
    fout1= open(outfile,'a')
    curline = fin.readline()
    fout1.write(originalFile+'\n')
    flag=0
    # josp
    position = 0
    while curline:
        if re.compile('skipSendingAnswers').search(curline) != None:
            # josp: tabulator number tabulator
            cputime = re.compile('\t\d+\t').findall(curline)
            # cputime = re.compile('\d+').findall(curline)
            cputime = float(cputime[position]) * 0.001
            fout1.write('computing cputime: ' + str(cputime) + '\n')
            fout1.write('computing walltime: ' + str(cputime) + '\n')
            flag = 1
        if re.compile('computing cputime: timeout').search(curline) != None:
            fout1.write('computing cputime: timeout\n')
            fout1.write('computing walltime: timeout\n')
            flag = 1
        curline = fin.readline()
    if flag == 0:
        fout1.write('computing cputime: \n')
        fout1.write('computing walltime: \n')
    fin.close()
    fout1.close()
    return

if os.path.exists('sg_result.txt'):
    os.remove('sg_result.txt')

parse1('../data/sg_d500_parsize5000_sibsize1000_ontoBroker.ontoBroker','sg_with_cycle_01.xml_results.txt','sg_result.txt',0)
parse1('../data/sg_d500_parsize10000_sibsize2000_ontoBroker.ontoBroker','sg_with_cycle_02.xml_results.txt','sg_result.txt',0)
parse1('../data/sg_d500_parsize20000_sibsize4000_ontoBroker.ontoBroker','sg_with_cycle_03.xml_results.txt','sg_result.txt',0)
parse1('../data/sg_d1000_parsize5000_sibsize1000_ontoBroker.ontoBroker','sg_with_cycle_04.xml_results.txt','sg_result.txt',0)
parse1('../data/sg_d1000_parsize10000_sibsize2000_ontoBroker.ontoBroker','sg_with_cycle_05.xml_results.txt','sg_result.txt',0)

if os.path.exists('win_result.txt'):
    os.remove('win_result.txt')

parse1('../data/win_upper50000_ontoBroker.ontoBroker','win_nonwin_tree_01.xml_results.txt','win_result.txt',0)
parse1('../data/win_upper100000_ontoBroker.ontoBroker','win_nonwin_tree_02.xml_results.txt','win_result.txt',0)
parse1('../data/win_upper250000_ontoBroker.ontoBroker','win_nonwin_tree_03.xml_results.txt','win_result.txt',0)
parse1('../data/win_upper500000_ontoBroker.ontoBroker','win_nonwin_tree_04.xml_results.txt','win_result.txt',0)
parse1('../data/win_upper1000000_ontoBroker.ontoBroker','win_nonwin_tree_05.xml_results.txt','win_result.txt',0)
