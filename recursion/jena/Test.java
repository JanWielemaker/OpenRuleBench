import java.io.*;
import java.util.*;
import java.lang.Math;
import java.lang.management.ManagementFactory;
import java.lang.management.ThreadMXBean;

import com.hp.hpl.jena.rdf.model.*;
import com.hp.hpl.jena.rdf.model.Model;

import com.hp.hpl.jena.reasoner.*;
import com.hp.hpl.jena.reasoner.rulesys.Rule;
import com.hp.hpl.jena.reasoner.rulesys.GenericRuleReasoner;

public class Test {
    public static void main (String args[]) {
	if (args.length < 5) {
	    usage();
	}
	String NS = "";
	Model model = ModelFactory.createDefaultModel(); 
	Property par = model.createProperty(NS, "par");
	Property sib = model.createProperty(NS, "sib");
	Property query = model.createProperty(NS, args[3]);
	Resource r = model.createResource("1");

	// reading in test data
	try {
	    FileReader input = new FileReader(args[0]);
	    System.out.println("Reading datafile: " + args[0] + " ...");
	    BufferedReader bufRead = new BufferedReader(input);
	    String first, second, line = bufRead.readLine();
	    while (line != null) {
		first = bufRead.readLine();
		second = bufRead.readLine();
		if (line.compareTo("par") == 0) {
		    model.createResource(first).addProperty(par, model.createResource(second));
		} 
		else if (line.compareTo("sib") == 0) {
		    model.createResource(first).addProperty(sib, model.createResource(second));
		}
		line = bufRead.readLine();
	    }
	    bufRead.close();
	} catch (Exception e) {
	    System.out.println("Exception encountered when reading in datafile:");
	    System.out.println(e);
	}
	System.out.println("Data loaded!");

	// computing
	try {
	    FileWriter output = new FileWriter(args[2]);
	    BufferedWriter bufWrite = new BufferedWriter(output);
	    bufWrite.write(args[0] + "\n");
	    bufWrite.flush();
	    
	    List rules = Rule.rulesFromURL("file:"+args[1]); 
	    Reasoner reasoner = new GenericRuleReasoner(rules);
	    InfModel inf = ModelFactory.createInfModel(reasoner, model);

	    if (args[4].compareTo("ff") == 0) {
		printTime(inf, null, query, null, bufWrite);
	    }
	    else if (args[4].compareTo("bf") == 0) {
		printTime(inf, r, query, null, bufWrite);
	    }
	    else if (args[4].compareTo("fb") == 0) {
		printTime(inf, null, query, r, bufWrite);
	    }
	    else {
		usage();
		System.exit(0);
	    }
	    bufWrite.close();
	} catch(Exception e) {
	    System.out.println("Exception encountered when computing:");
	    System.out.println(e);
	}
	System.out.println("Processed datafile : " + args[0] );
	System.out.println("Processed rulefile : " + args[1] );
	System.out.println("Times are recorded in: " + args[2]);
    }

    static void usage() {
	System.out.println("usage:");
	System.out.println("java Test <data_file> <rule_file> <result_file> <query> <pattern>");
	System.out.println("     query can be only one of {tc, sg}");
	System.out.println("     pattern can be only one of {ff, bf, fb}");
	System.exit(0);
    }
    
    static void printTime(InfModel inf, Resource r1, Property p, Resource r2, BufferedWriter bw) {
	long starttime_cpu, endtime_cpu, starttime_sys, endtime_sys;
	double cputime, walltime;
	ThreadMXBean tb_cpu = ManagementFactory.getThreadMXBean();
	starttime_sys = System.nanoTime();
	starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
	//inf.prepare();

	Iterator list = inf.listStatements(r1, p, (RDFNode)r2);
	long count = 0;
	while (list.hasNext()) {
	    count ++;
	    list.next();
	    //System.out.println("    " + list.next());
	}
	try {
	    bw.write("solutions: " + count + "\n");
	    endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
	    endtime_sys = System.nanoTime();
	    cputime = (endtime_cpu - starttime_cpu) * 1e-9;
	    cputime = Math.round(cputime * 1000) * 1e-3;
	    walltime = (endtime_sys - starttime_sys) * 1e-9;
	    walltime = Math.round(walltime * 1000) * 1e-3;
	    bw.write("computing cputime: " + cputime + "\n");
	    bw.write("computing walltime: " + walltime + "\n");
	    bw.flush();
	} catch (Exception e) {
	    System.out.println("Exceptions encountered when writing times:");
	    System.out.println(e);
	}
    }
}
