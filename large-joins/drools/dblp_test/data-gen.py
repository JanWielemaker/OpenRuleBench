import re
import sys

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
        for i in range(len(parsed)):
            fout.write(parsed[i] + '\n')
        curline = fin.readline()
    fin.close()
    fout.close()
    return

convert('dblp.data', 'dblp_data.drools')

        
