import re
import os

def parse1(infile,outfile):
    fin = open(infile, 'r')
    fout1= open(outfile,'w')
    curline = fin.readline()
    flag = 0
    while curline:
        if re.compile('allSameSynset').search(curline) != None:
            if (flag == 1):
                fout1.write('loading time:\ntimeout\n')
                fout1.write('computing time:\ntimeout\n')
            flag = 1
            fout1.write('allSameSynset\n')
        elif re.compile('allGlosses').search(curline) != None:
            if (flag == 1):
                fout1.write('loading time:\ntimeout\n')
                fout1.write('computing time:\ntimeout\n')
            flag = 1
            fout1.write('allGlosses\n')
        elif re.compile('allDirectHypernyms').search(curline) != None:
            if (flag == 1):
                fout1.write('loading time:\ntimeout\n')
                fout1.write('computing time:\ntimeout\n')
            flag = 1
            fout1.write('allDirectHypernyms\n')
        elif re.compile('allHypernyms').search(curline) != None:
            if (flag == 1):
                fout1.write('loading time:\ntimeout\n')
                fout1.write('computing time:\ntimeout\n')
            flag = 1
            fout1.write('allHypernyms\n')
        elif re.compile('allDirectHyponyms').search(curline) != None:
            if (flag == 1):
                fout1.write('loading time:\ntimeout\n')
                fout1.write('computing time:\ntimeout\n')
            flag = 1
            fout1.write('allDirectHyponyms\n')
        elif re.compile('allHyponyms').search(curline) != None:
            if (flag == 1):
                fout1.write('loading time:\ntimeout\n')
                fout1.write('computing time:\ntimeout\n')
            flag = 1
            fout1.write('allHyponyms\n')
        elif re.compile('allDirectMeronyms').search(curline) != None:
            if (flag == 1):
                fout1.write('loading time:\ntimeout\n')
                fout1.write('computing time:\ntimeout\n')
            flag = 1
            fout1.write('allDirectMeronyms\n')
        elif re.compile('allMeronyms').search(curline) != None:
            if (flag == 1):
                fout1.write('loading time:\ntimeout\n')
                fout1.write('computing time:\ntimeout\n')
            flag = 1
            fout1.write('allMeronyms\n')
        elif re.compile('allDirectHolonyms').search(curline) != None:
            if (flag == 1):
                fout1.write('loading time:\ntimeout\n')
                fout1.write('computing time:\ntimeout\n')
            flag = 1
            fout1.write('allDirectHolonyms\n')
        elif re.compile('allHolonyms').search(curline) != None:
            if (flag == 1):
                fout1.write('loading time:\ntimeout\n')
                fout1.write('computing time:\ntimeout\n')
            flag = 1
            fout1.write('allHolonyms\n')
        elif re.compile('allDirectTroponyms').search(curline) != None:
            if (flag == 1):
                fout1.write('loading time:\ntimeout\n')
                fout1.write('computing time:\ntimeout\n')
            flag = 1
            fout1.write('allDirectTroponyms\n')
        elif re.compile('allTroponyms').search(curline) != None:
            if (flag == 1):
                fout1.write('loading time:\ntimeout\n')
                fout1.write('computing time:\ntimeout\n')
            flag = 1
            fout1.write('allTroponyms\n')
        elif re.compile('allDirectAdjectiveClusters').search(curline) != None:
            if (flag == 1):
                fout1.write('loading time:\ntimeout\n')
                fout1.write('computing time:\ntimeout\n')
            flag = 1
            fout1.write('allDirectAdjectiveClusters\n')
        elif re.compile('allAdjectiveClusters').search(curline) != None:
            if (flag == 1):
                fout1.write('loading time:\ntimeout\n')
                fout1.write('computing time:\ntimeout\n')
            flag = 1
            fout1.write('allAdjectiveClusters\n')
        elif re.compile('allAntonyms').search(curline) != None:
            if (flag == 1):
                fout1.write('loading time:\ntimeout\n')
                fout1.write('computing time:\ntimeout\n')
            flag = 1
            fout1.write('allAntonyms\n')
        elif re.compile('Init time').search(curline) != None:
            time_l = re.compile('\d+').findall(curline)
            time = int(time_l[0]) * 0.001
            fout1.write('loading time:\n' + str(time) + '\n')
            flag = 0
        elif re.compile('==>>').search(curline) != None:
            time_l = re.compile('\d+').findall(curline)
            time = int(time_l[4]) * 0.001
            fout1.write('computing time:\n' + str(time) + '\n')
            flag = 0
        curline = fin.readline()
    if (flag == 1):
        fout1.write('loading time:\ntimeout\n')
        fout1.write('computing time:\ntimeout\n')
    fin.close()
    fout1.close()
    return

parse1('raw_results.txt','results.txt')
