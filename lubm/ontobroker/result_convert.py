import re
import os
import sys
import shutil

# parse infile (such as tc_result.txt) into the format of
# the output of other systems (such as xsb).
def parse(infile):
    filename_p = re.compile('\d+_univs')
    query_p    = re.compile('Query\d+')
    cputime_p  = re.compile('\d+\s*ms')
    number_p   = re.compile('\d+[.\d+]*')
    timeout_p  = re.compile('timeout')
    fin = open(infile, 'r')
    python_tempfile = 'python_tempfile'
    fout= open(python_tempfile,'w')
    curline = fin.readline()
    while curline:
        if filename_p.search(curline) != None:  # filename 
            fout.write(curline)
        elif query_p.search(curline) != None:  # filename 
            query_str = (query_p.findall(curline))[0]
            fout.write(query_str + '\n')
            cputimes = (cputime_p.findall(curline))[0]
            cputime  = (number_p.findall(cputimes))[0]
            cputime  = int(cputime) * 0.001
            fout.write('computing cputime: ' + str(cputime) + '\n')
            fout.write('computing walltime: ' + str(cputime) + '\n')
        elif timeout_p.search(curline) != None:  # cputime timeout
            fout.write(curline)
        curline = fin.readline()
    fin.close()
    fout.close()
    # parsed results are written to python_tempfile

    # copy python_tempfile to infile, and delete python_tempfile
    shutil.copyfile('python_tempfile', infile)
    os.remove('python_tempfile')
    return

# parse the initial result file
parse('ontobroker_result_time.txt')
