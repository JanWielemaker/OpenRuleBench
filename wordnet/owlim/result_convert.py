import re
import os

def parse1(infile,outfile):
    fin = open(infile, 'r')
    fout1= open(outfile,'w')
    curline = fin.readline()
    loading_or_computing = 1
    loading_time = 0
    while curline:
        if re.compile('allSameSynset').search(curline) != None:
            fout1.write('allSameSynset\n')
        elif re.compile('allGlosses').search(curline) != None:
            fout1.write('allGlosses\n')
        elif re.compile('allDirectHypernyms').search(curline) != None:
            fout1.write('allDirectHypernyms\n')
        elif re.compile('allHypernyms').search(curline) != None:
            fout1.write('allHypernyms\n')
        elif re.compile('allDirectHyponyms').search(curline) != None:
            fout1.write('allDirectHyponyms\n')
        elif re.compile('allHyponyms').search(curline) != None:
            fout1.write('allHyponyms\n')
        elif re.compile('allDirectMeronyms').search(curline) != None:
            fout1.write('allDirectMeronyms\n')
        elif re.compile('allMeronyms').search(curline) != None:
            fout1.write('allMeronyms\n')
        elif re.compile('allDirectHolonyms').search(curline) != None:
            fout1.write('allDirectHolonyms\n')
        elif re.compile('allHolonyms').search(curline) != None:
            fout1.write('allHolonyms\n')
        elif re.compile('allDirectTroponyms').search(curline) != None:
            fout1.write('allDirectTroponyms\n')
        elif re.compile('allTroponyms').search(curline) != None:
            fout1.write('allTroponyms\n')
        elif re.compile('allDirectAdjectiveClusters').search(curline) != None:
            fout1.write('allDirectAdjectiveClusters\n')
        elif re.compile('allAdjectiveClusters').search(curline) != None:
            fout1.write('allAdjectiveClusters\n')
        elif re.compile('allAntonyms').search(curline) != None:
            fout1.write('allAntonyms\n')
        elif re.compile('loading time:').search(curline) != None:
            fout1.write('loading time:\n')
        elif re.compile('computing time:').search(curline) != None:
            fout1.write('computing time:\n')
        elif re.compile('real: ').search(curline) != None:
            #time_l = re.compile('\d+').findall(curline)
            #time = int(time_l[0]) + (float(time_l[1])/100)
	    time_l = re.compile('\d+.\d+').findall(curline)
	    time = float(time_l[0])
	    #print(str(time_l[0]) + ','+ str(time_l[0]) +','+str(time)+'\n')
	    if loading_or_computing == 1:
	      fout1.write(str(time) + '\n')
	      loading_time = time
	      loading_or_computing = 2
	    else:
	      #computing_time = time - loading_time
	      fout1.write(str(computing_time) + ' ('+ str(time) +')\n')
	      fout1.write(str(computing_time) + '\n')
	      loading_or_computing = 1
        curline = fin.readline()
    fin.close()
    fout1.close()
    return

parse1('raw_results.txt','results.txt')
