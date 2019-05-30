import re
import os
import shutil
import sys

# parse infile (such as tc_result.txt) into the format of
# the output of other systems (such as xsb).
def parse(infile):
    # define patterns to be found 
    cputime_p  = re.compile('Time for all answer sets')
    walltime_p = re.compile('real')
    number_p   = re.compile('\d+[.\d+]*')
    timeout_p  = re.compile('timeout')
    filename1_p = re.compile('d\d+_relsize\d+')
    filename2_p = re.compile('upper\d+')
    pattlist = [cputime_p, walltime_p, timeout_p, filename1_p, filename2_p]
    # define a temp file to store results
    fin = open(infile, 'r')
    python_tempfile = 'python_tempfile'
    fout= open(python_tempfile,'w')
    # process infile
    retlist = proceed(fin, pattlist)
    patpos = retlist[1]
    while patpos > -1:
        curline = retlist[2]
        if patpos == 0: # cputime
            cputime = number_p.findall(curline)
            if len(cputime) > 0:
                cputime = int(float(cputime[0]) * 1000) * 0.001
                fout.write('computing cputime: ' + str(cputime) + '\n')
            else:
                fout.write('computing cputime: n/a \n')
        elif patpos == 1: # walltime
            walltime_l = number_p.findall(curline)
            walltime = int(walltime_l[0]) * 60 + float(walltime_l[1])
            fout.write('computing walltime: ' + str(walltime) + '\n')
        else:
            fout.write(curline)
        retlist = proceed(retlist[0], pattlist)
        patpos = retlist[1]
    fin.close()
    fout.close()
    # copy python_tempfile to infile, and delete python_tempfile
    shutil.move('python_tempfile', infile)
    return

# read file fp line by line and match each line against each pattern in pattlist
# return the matched pattern's position in pattern list, and the modified fp
def proceed(fp, pattlist):
    line = fp.readline()
    while line:
        for p in pattlist:
            if p.search(line) != None:
                idx = pattlist.index(p)
                return [fp, idx, line]
        line = fp.readline()
    return [fp, -1]

def subtract(read,all,final):
    cputime_p   = re.compile('computing cputime:')
    walltime_p  = re.compile('computing walltime:')
    timeout_p   = re.compile('timeout')
    number_p    = re.compile('\d+[.\d+]*')
    filename1_p = re.compile('d\d+_relsize\d+')
    filename2_p = re.compile('upper\d+')
    fread = open(read, 'r')
    fall  = open(all,  'r')
    ffinal= open(final,'w')
    l1 = fread.readline()
    l2 = fall.readline()
    cputime = 0
    walltime= 0
    while l1 and l2:
        if timeout_p.search(l1) != None: #loading timeout
            ffinal.write(l1)
        elif timeout_p.search(l2) != None: #inferrence timeout
            ffinal.write(l2)
        elif cputime_p.search(l1) != None and cputime_p.search(l2) != None:
            read_cpu = number_p.findall(l1)
            all_cpu  = number_p.findall(l2)
            if len(read_cpu) > 0 and len(all_cpu) > 0: #actual times
                read_cpu = float(read_cpu[0])
                all_cpu  = float(all_cpu[0])
                cputime = all_cpu - read_cpu
                ffinal.write('computing cputime: ' + str(cputime) + '\n')
            else: # times are n/a
                ffinal.write('computing cputime: n/a \n')
                cputime = 0
        elif walltime_p.search(l1) != None and walltime_p.search(l2) != None:
            read_wall = number_p.findall(l1)
            read_wall = float(read_wall[0])
            all_wall  = number_p.findall(l2)
            all_wall  = float(all_wall[0])
            walltime = all_wall - read_wall
            if cputime > walltime:
                print 'warning: cputime > walltime ...'
                walltime = cputime
            ffinal.write('computing walltime: ' + str(walltime) + '\n')
        elif l1 == l2:
            ffinal.write(l1)
        l1 = fread.readline()
        l2 = fall.readline()
    fread.close()
    fall.close()
    ffinal.close()

files = []
for arg in sys.argv[1:]:
    files.append(arg)

# reformat results
parse(files[0])
parse(files[1])

# generate files[2] by substracting reading times from all times
subtract(files[0],files[1],files[2])
