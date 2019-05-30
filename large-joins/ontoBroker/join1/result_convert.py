# $Header: /var/cvs/rulebench/openrulebench/large-joins/ontoBroker/join1/result_convert.py,v 1.3 2010/04/01 14:14:04 paul_fodor Exp $
import re
import os

def parse1(infile):
    print 'parse1: ', infile
    fin = open(infile, 'r')
    fout1= open('join_result.txt','a')
    fout2= open('join_bf_result.txt','a')
    fout3= open('join_fb_result.txt','a')
    fout1.write('../../data/'+infile+'\n')
    fout2.write('../../data/'+infile+'\n')
    fout3.write('../../data/'+infile+'\n')
    # number_p   = re.compile('\d+')
    curline = fin.readline()
    while curline:
        #fout1.write(curline)
        print '    curline: ', curline
        if re.compile('tc q1').search(curline) != None:
            cputime = re.compile('\t\d+\t').findall(curline)
            cputime = float(cputime[0]) * 0.001
            fout1.write('b2'+'\n')
            fout1.write('loading cputime: 0.000\nloading walltime: 0.000\n')
            fout1.write('computing cputime: ' + str(cputime) + '\n')
            fout1.write('computing walltime: ' + str(cputime) + '\n')
        elif re.compile('tc q2').search(curline) != None:
            cputime = re.compile('\t\d+\t').findall(curline)
            cputime = float(cputime[0]) * 0.001
            fout1.write('b1'+'\n')
            fout1.write('loading cputime: 0.000\nloading walltime: 0.000\n')
            fout1.write('computing cputime: ' + str(cputime) + '\n')
            fout1.write('computing walltime: ' + str(cputime) + '\n')
        elif re.compile('tc q3').search(curline) != None:
            cputime = re.compile('\t\d+\t').findall(curline)
            cputime = float(cputime[0]) * 0.001
            fout1.write('a'+'\n')
            fout1.write('loading cputime: 0.000\nloading walltime: 0.000\n')
            fout1.write('computing cputime: ' + str(cputime) + '\n')
            fout1.write('computing walltime: ' + str(cputime) + '\n')
        elif re.compile('tc q4').search(curline) != None:
            cputime = re.compile('\t\d+\t').findall(curline)
            cputime = float(cputime[0]) * 0.001
            fout2.write('b2'+'\n')
            fout2.write('loading cputime: 0.000\nloading walltime: 0.000\n')
            fout2.write('computing cputime: ' + str(cputime) + '\n')
            fout2.write('computing walltime: ' + str(cputime) + '\n')
        elif re.compile('tc q5').search(curline) != None:
            cputime = re.compile('\t\d+\t').findall(curline)
            cputime = float(cputime[0]) * 0.001
            fout2.write('b1'+'\n')
            fout2.write('loading cputime: 0.000\nloading walltime: 0.000\n')
            fout2.write('computing cputime: ' + str(cputime) + '\n')
            fout2.write('computing walltime: ' + str(cputime) + '\n')
        elif re.compile('tc q6').search(curline) != None:
            cputime = re.compile('\t\d+\t').findall(curline)
            cputime = float(cputime[0]) * 0.001
            fout2.write('a'+'\n')
            fout2.write('loading cputime: 0.000\nloading walltime: 0.000\n')
            fout2.write('computing cputime: ' + str(cputime) + '\n')
            fout2.write('computing walltime: ' + str(cputime) + '\n')
        elif re.compile('tc q7').search(curline) != None:
            cputime = re.compile('\t\d+\t').findall(curline)
            cputime = float(cputime[0]) * 0.001
            fout3.write('b2'+'\n')
            fout3.write('loading cputime: 0.000\nloading walltime: 0.000\n')
            fout3.write('computing cputime: ' + str(cputime) + '\n')
            fout3.write('computing walltime: ' + str(cputime) + '\n')
        elif re.compile('tc q8').search(curline) != None:
            cputime = re.compile('\t\d+\t').findall(curline)
            cputime = float(cputime[0]) * 0.001
            fout3.write('b1'+'\n')
            fout3.write('loading cputime: 0.000\nloading walltime: 0.000\n')
            fout3.write('computing cputime: ' + str(cputime) + '\n')
            fout3.write('computing walltime: ' + str(cputime) + '\n')
        elif re.compile('tc q9').search(curline) != None:
            cputime = re.compile('\t\d+\t').findall(curline)
            cputime = float(cputime[0]) * 0.001
            fout3.write('a'+'\n')
            fout3.write('loading cputime: 0.000\nloading walltime: 0.000\n')
            fout3.write('computing cputime: ' + str(cputime) + '\n')
            fout3.write('computing walltime: ' + str(cputime) + '\n')
        curline = fin.readline()
    fin.close()
    fout1.close()
    fout2.close()
    fout3.close()
    return

def parse2(infile):
    print 'parse2: ', infile
    fin = open(infile, 'r')
    fout1= open('join_duplicate_result.txt','a')
    fout1.write('../../data/'+infile+'\n')
    number_p   = re.compile('\d+')
    curline = fin.readline()
    while curline:
        #fout1.write(curline)
        print '    curline: ', curline
        if re.compile('tc q1').search(curline) != None:
            cputime = re.compile('\t\d+\t').findall(curline)
            cputime = float(cputime[0]) * 0.001
            fout1.write('b2'+'\n')
            fout1.write('loading cputime: 0.000\nloading walltime: 0.000\n')
            fout1.write('computing cputime: ' + str(cputime) + '\n')
            fout1.write('computing walltime: ' + str(cputime) + '\n')
        elif re.compile('tc q2').search(curline) != None:
            cputime = re.compile('\t\d+\t').findall(curline)
            cputime = float(cputime[0]) * 0.001
            fout1.write('b1'+'\n')
            fout1.write('loading cputime: 0.000\nloading walltime: 0.000\n')
            fout1.write('computing cputime: ' + str(cputime) + '\n')
            fout1.write('computing walltime: ' + str(cputime) + '\n')
        elif re.compile('tc q3').search(curline) != None:
            cputime = re.compile('\t\d+\t').findall(curline)
            cputime = float(cputime[0]) * 0.001
            fout1.write('a'+'\n')
            fout1.write('loading cputime: 0.000\nloading walltime: 0.000\n')
            fout1.write('computing cputime: ' + str(cputime) + '\n')
            fout1.write('computing walltime: ' + str(cputime) + '\n')
        curline = fin.readline()
    fin.close()
    fout1.close()
    return
#josp
if os.path.exists('join_result.txt'):
    os.remove('join_result.txt')
if os.path.exists('join_bf_result.txt'):
    os.remove('join_bf_result.txt')
if os.path.exists('join_fb_result.txt'):
    os.remove('join_fb_result.txt')
if os.path.exists('join_duplicate_result.txt'):
    os.remove('join_duplicate_result.txt')

parse1('d1000_relsize10000_ontoBroker_cyc.xml_results.txt')
parse1('d1000_relsize250000_ontoBroker_cyc.xml_results.txt')
parse1('d1000_relsize50000_ontoBroker_cyc.xml_results.txt')

parse2('duplicates_d1000_relsize10000_ontoBroker_cyc.xml_results.txt')
parse2('duplicates_d1000_relsize50000_ontoBroker_cyc.xml_results.txt')
parse2('duplicates_d1000_relsize250000_ontoBroker_cyc.xml_results.txt')
