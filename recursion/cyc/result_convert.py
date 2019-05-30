import re
import os

# parse infile (such as tc_result_raw.txt) into the format of the output of other systems (such as xsb)
def parse1(infile):
    fin = open(infile, 'r')
    os.remove('tc_result.txt')
    fout1= open('tc_result.txt','w')
    filename_p = re.compile('../data/tc_d\d+_parsize\d+_cyc_cyc.cyc')
    filename_p2 = re.compile('../data/tc_d\d+_parsize\d+_cyc_nocyc.cyc')
    ff  = re.compile('\#\$node-\d+ ')
    nil_p = re.compile(' NIL ')
    timeout_p = re.compile('computing cputime: timeout') 
    number_p   = re.compile('\d+\.\d+')
    end_one_test  = re.compile('ThePrototypicalnode-Type')
    walltime = 0.0
    curline = fin.readline()
    while curline:
        if filename_p.search(curline) != None:  # filename 
            filename = filename_p.findall(curline)
            fout1.write(filename[0]+'\n')
            walltime = 0.0
        if filename_p2.search(curline) != None:  # filename 
            filename = filename_p2.findall(curline)
            fout1.write(filename[0]+'\n')
            walltime = 0.0
        elif timeout_p.search(curline) != None:  # cputime timeout
            fout1.write('computing cputime: timeout\n')
            fout1.write('computing walltime: timeout\n')
        elif end_one_test.search(curline) != None:  # cputime
            if walltime==0:
            	fout1.write('computing cputime: \n')
            	fout1.write('computing walltime: \n')
            else:
            	fout1.write('computing cputime: ' + str(walltime) + '\n')
            	fout1.write('computing walltime: ' + str(walltime) + '\n')
        elif nil_p.search(curline) != None:  # cputime
            cputime = 0
        elif ff.search(curline) != None:  # cputime
            cputime = number_p.findall(curline)
            # print(cputime)
            walltime = walltime + float(cputime[1])
        curline = fin.readline()
    fin.close()
    fout1.close()
    return

parse1('tc_result_raw.txt')
