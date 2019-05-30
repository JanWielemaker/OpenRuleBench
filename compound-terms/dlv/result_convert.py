import re
import os
import sys

# parse infile (such as tc_result.txt) into the format of
# the output of other systems (such as xsb).
def parse(infile):
    filename_p = re.compile('steps:')
    filename2_p= re.compile('queens:')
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
        elif filename2_p.search(curline) != None:       # queens filename
            fout.write(curline)
        elif cputime_p.search(curline) != None:  # cputime
            cputime = number_p.findall(curline)
            if len(cputime) > 0:
                fout.write('computing cputime: ' + cputime[0] + '\n')
            else:
                fout.write('computing cputime: n/a \n')
        elif walltime_p.match(curline) != None: # walltime
            walltime_l = number_p.findall(curline)
            walltime = int(walltime_l[0]) * 60 + float(walltime_l[1])
            fout.write('computing walltime: ' + str(walltime) + '\n')
        elif timeout_p.search(curline) != None:  # cputime timeout
            fout.write('computing ' + curline)
        curline = fin.readline()
    fin.close()
    fout.close()
    # parsed results are written to python_tempfile

    # copy python_tempfile to infile, and delete python_tempfile
    fin = open(python_tempfile, 'r')
    fout = open(infile, 'w')
    curline = fin.readline()
    while curline:
        fout.write(curline)
        curline = fin.readline()
    fin.close()
    fout.close()
    os.remove(python_tempfile)
    return


tests = []
for arg in sys.argv[1:]:
    tests.append(arg)

if len(tests) == 0:
    sys.exit()

if tests[0] == 'puzzle':
    parse('puzzle_result.txt')
elif tests[0] == 'queens':
    parse('queens_result.txt')
else:
    print 'unknown test:', tests[0]
    sys.exit()
