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
    curline = fin.readline()
    while curline:
        curline1 = string.replace(curline, "('", '\n')
        curline2 = string.replace(curline1, "','", '\n')
        curline3 = string.replace(curline2, "',", '\n')
        curline4 = string.replace(curline3, ',', '\n')
        curline5 = string.replace(curline4, ').', '')
        fout.write(curline5)
        curline = fin.readline()
    fin.close()
    fout.close()
    return

convert('mondial.data', 'mondial_data.drools')

        
