import re
import sys

# convert infile in XSB syntax into one perdicate/arg each line
# each predicate will be seprated with 'lineseparator', since they may
#     have different arities
def convert(infile, outfile):
    try:
        fin = open(infile, 'r')
        fout= open(outfile,'w')
    except IOError:
        print 'File:', infile, 'does not exist, exiting ...'
        sys.exit()
    arg = re.compile('\w+')
    curline = fin.readline()
    while curline:
        parsed = arg.findall(curline)
        if len(parsed) == 2:
            fout.write(parsed[0]+'\n'+parsed[1]+'\n\n')
        elif len(parsed) == 3:
            fout.write(parsed[0]+'\n'+parsed[1]+'\n'+parsed[2]+'\n')
        else:
            print 'arity > 3, exiting ...'
            print '    pred:', curline
            sys.exit()
        curline = fin.readline()
    return

convert('wine.data', 'wine_data.drools')
