# convert data to right format by double quoting strings
import sys
import string

def convert(infile, outfile):
    try:
        fin = open(infile, 'r')
        fout= open(outfile,'w')
    except IOError:
        print 'File:', infile, 'does not exist, exiting ...'
        sys.exit()
    curline = fin.readline()
    while curline:
        curline1 = string.replace(curline, '\'', '"')
        fout.write(curline1)
        curline = fin.readline()
    fin.close()
    fout.close()
    return

convert('dblp.data', 'dblp_data.dlv')

        
