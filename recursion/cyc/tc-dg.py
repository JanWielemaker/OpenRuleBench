import re
import os

def generate(outfile):
    fout1= open(outfile,'w')
    for i in range(0,2001):
        fout1.write('(CYC-CREATE-NEW-PERMANENT "node-'+str(i)+'")\n')
    fout1.write('(csetq *forward-inference-enabled?* nil)')
    for i in range(0,2001):
        fout1.write('(CYC-ASSERT-WFF \'(#$isa #$node-'+str(i)+' #$node-type) #$BaseKB)\n')
    fout1.write('(csetq *forward-inference-enabled?* t)')
    fout1.close()
    return

generate('declarations.lisp')
