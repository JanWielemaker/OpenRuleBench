import re
import os
import sys
import shutil

# parse infile (such as tc_result.txt) into the format of
# the output of other systems (such as xsb).
def parse(infile):
    filename_p = re.compile('\d+_univs')
    query_p    = re.compile('Query\d+')
    cputime_p  = re.compile('Time for all answer sets')
    walltime_p = re.compile('real')
    number_p   = re.compile('\d+[.\d+]*')
    timeout_p = re.compile('timeout')
    fin = open(infile, 'r')
    python_tempfile = 'python_tempfile'
    fout= open(python_tempfile,'w')
    curline = fin.readline()
    while curline:
        if filename_p.search(curline) != None:  # filename 
            fout.write(curline)
        elif query_p.search(curline) != None:  # filename 
            fout.write(curline)
        elif cputime_p.search(curline) != None:  # cputime
            cputime = number_p.findall(curline)
            if len(cputime) > 0:
                fout.write('computing cputime: ' + cputime[0] + ' sec.\n')
            else:
                fout.write('computing cputime: n/a \n')
        elif walltime_p.match(curline) != None: # walltime
            walltime_l = number_p.findall(curline)
            walltime = int(walltime_l[0]) * 60 + float(walltime_l[1])
            fout.write('computing walltime: ' + str(walltime) + ' sec.\n')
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
parse('dlv_result_time.txt')
