import re
import os
import shutil

# parse infile (such as tc_result.txt) into the format of
# the output of other systems (such as xsb).
def parse(infile):
    filename_p = re.compile('upper\d+_pattern')
    insert_p   = re.compile('inserting')
    select_p   = re.compile('selecting')
    cputime_p  = re.compile('Time for all answer sets')
    walltime_p = re.compile('real')
    number_p   = re.compile('\d+[.\d+]*')
    timeout_p = re.compile('timeout')
    fin = open(infile, 'r')
    python_tempfile = 'python_tempfile'
    fout= open(python_tempfile,'w')
    insert = 1  #whether current time is insert time
    curline = fin.readline()
    while curline:
        if filename_p.search(curline) != None:  # filename
            fout.write(curline)
        elif insert_p.match(curline) != None:   # insert
            insert = 1
        elif select_p.match(curline) != None:   # delect
            insert = 0
        elif cputime_p.search(curline) != None: # cputime
            if insert == 1:
                cputime_i = number_p.findall(curline)
                fout.write('inserting cputime: ' + cputime_i[0] + '\n')
            else:
                cputime_s = number_p.findall(curline)
                fout.write('selecting cputime: ' + cputime_s[0] + '\n')
        elif walltime_p.match(curline) != None: # walltime
            if insert == 1:
                walltime_i_l = number_p.findall(curline)
                walltime_i = int(walltime_i_l[0]) * 60 + float(walltime_i_l[1])
                fout.write('inserting walltime: ' + str(walltime_i) + '\n')
            else:
                walltime_s_l = number_p.findall(curline)
                walltime_s = int(walltime_s_l[0]) * 60 + float(walltime_s_l[1])
                fout.write('selecting walltime: ' + str(walltime_s - walltime_i) + '\n')
        elif timeout_p.search(curline) != None: # cputime timeout
            if insert == 1:
                fout.write('inserting ' + curline)
            else:
                fout.write('selecting ' + curline)
        curline = fin.readline()
    fin.close()
    fout.close()
    # parsed results are written to python_tempfile

    # copy python_tempfile to infile, and delete python_tempfile
    shutil.copyfile(python_tempfile, infile)
    os.remove(python_tempfile)
    return

parse('result.txt')
