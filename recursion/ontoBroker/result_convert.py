import re, os, sys

def parse1():
   fin = open(infile, 'r')
   fout1 = open(outfile, 'w')
   curline = fin.readline()
   flag = 1
   while curline:
       isComment = curline.startswith("#")
       if isComment:
           isComment = True
       elif (re.compile('_output').search(curline) != None): #filename
           if(flag == 0):
               fout1.write('computing cputime: \ncomputing walltime: \n') 
               # no time was found or some error was encounted
           fout1.write(curline)
           flag = 0
       elif (re.compile('computing cputime: timeout').search(curline) != None):
           fout1.write('computing cputime: timeout\n')
           fout1.write('computing walltime: timeout\n')
           flag = 1
       else:
           if(flag == 0):
               # cputime = re.compile('\t\d+\t').findall(curline)
               cputimeArray = curline.split('\t')
               cputime = cputimeArray[2]
               print 'curline=' + curline
               print 'cputime=' + cputime
               if(cputime == 'error'):
                    fout1.write('computing cputime: \ncomputing walltime: \n')
               elif (cputime == 'timeout'):
                   fout1.write('computing cputime: timeout\n')
                   fout1.write('computing walltime: timeout\n')
               else:
                   cputime = float(cputime) * 0.001
                   fout1.write('computing cputime: ' + str(cputime) + '\n')
                   fout1.write('computing walltime: ' + str(cputime) + '\n')
               flag = 1
       curline = fin.readline()
   fin.close()
   fout1.close()
   return

infile = sys.argv[1]
outfile = sys.argv[2]
parse1()

