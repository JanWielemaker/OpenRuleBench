import re
import os
import shutil
import sys

def subtract(read,all,final):
    cputime_p   = re.compile('computing cputime:')
    walltime_p  = re.compile('computing walltime:')
    timeout_p   = re.compile('timeout')
    number_p    = re.compile('\d+[.\d+]*')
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

# generate files[2] by substracting reading times from all times
subtract(files[0],files[1],files[2])
