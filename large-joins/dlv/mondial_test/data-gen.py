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
        curline = string.replace(curline, ',', '+++')
        curline = string.replace(curline, "('", '("')
        curline = string.replace(curline, "'+++'", '","')
        curline = string.replace(curline, "'+++", '","')
        curline = string.replace(curline, '+++', '","')
        curline = string.replace(curline, ').', '").')
        fout.write(curline)
        curline = fin.readline()
    fin.close()
    fout.close()
    return

convert('mondial.data', 'mondial_data.dlv')
