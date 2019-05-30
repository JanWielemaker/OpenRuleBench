#!/bin/bash

if [ ! -e 'wn_s.rdfs' ]
then
	tar -zxvf data_raw.tgz
	javac DataFormat.java

	rm -f wn_s_ant.rdfs
	less wn_s.data > wn_s_ant.tmp
	less wn_ant.data >> wn_s_ant.tmp
	java DataFormat wn_s_ant.tmp wn_s_ant.rdfs
	rm -f wn_s_ant.tmp
	
	rm -f wn_s_ent.rdfs
	less wn_s.data > wn_s_ent.tmp
	less wn_ent.data >> wn_s_ent.tmp
	java DataFormat wn_s_ent.tmp wn_s_ent.rdfs
	rm -f wn_s_ent.tmp
	
	rm -f wn_s_hyp.rdfs
	less wn_s.data > wn_s_hyp.tmp
	less wn_hyp.data >> wn_s_hyp.tmp
	java DataFormat wn_s_hyp.tmp wn_s_hyp.rdfs
	rm -f wn_s_hyp.tmp
	
	rm -f wn_s_g.rdfs
	less wn_s.data > wn_s_g.tmp
	less wn_g.data >> wn_s_g.tmp
	java DataFormat wn_s_g.tmp wn_s_g.rdfs
	rm -f wn_s_g.tmp
	
	rm -f wn_s_mm.rdfs
	less wn_s.data > wn_s_mm.tmp
	less wn_mm.data >> wn_s_mm.tmp
	java DataFormat wn_s_mm.tmp wn_s_mm.rdfs
	rm -f wn_s_mm.tmp
	
	rm -f wn_s_sim.rdfs
	less wn_s.data > wn_s_sim.tmp
	less wn_sim.data >> wn_s_sim.tmp
	java DataFormat wn_s_sim.tmp wn_s_sim.rdfs
	rm -f wn_s_sim.tmp
	
	rm -f wn_s.rdfs
	java DataFormat wn_s.data wn_s.rdfs
fi
