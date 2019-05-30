import re
import sys
import string

# convert infile in XSB syntax into one perdicate/arg each line
def convert(infile, outfile):
    try:
        fin = open(infile, 'r')
        fout= open(outfile,'w')
    except IOError:
        print 'File:', infile, 'does not exist, exiting ...'
        sys.exit()
    # define patterns
    arg = re.compile('\'[^\']+\'|\w+')
    curline = fin.readline()
    while curline:
        parsed = arg.findall(curline)
        if len(parsed) != 4:
            print 'Error in parsing file:', infile
            print '    curline:', curline
            sys.exit()
        a1 = parsed[1]
        a2 = parsed[2]
        a3 = parsed[3]
        wordp = re.compile('\w+')
        a3_l = wordp.findall(a3)
        a3 = ''
        for i in a3_l:
            a3 += i
        towrite = '(att (slot0 ' + a1 + ') (slot1 ' + a2 + ') (slot2 \'' + a3 + '\'))\n'
        fout.write(towrite)
        curline = fin.readline()
    fin.close()
    fout.close()
    return

convert('dblp.data', 'dblp_data.clp')
        
