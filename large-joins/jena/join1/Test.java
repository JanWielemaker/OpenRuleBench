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
    public static long starttime_cpu, endtime_cpu, starttime_sys, endtime_sys;
    public static double cputime, walltime;
    public static ThreadMXBean tb_cpu = ManagementFactory.getThreadMXBean();
    public static BufferedWriter bw;
    public static FileWriter output;

    public static void main (String args[]) {
	if (args.length < 5) {
	    usage();
	}
	String NS = "";
	Model model = ModelFactory.createDefaultModel(); 
	Property query = model.createProperty(NS, args[3]);
	Resource r = model.createResource("1");

	// reading in test data
	try {
	    FileReader input = new FileReader(args[0]);
	    System.out.println("Reading datafile: " + args[0] + " ...");
	    BufferedReader bufRead = new BufferedReader(input);
	    String first, second, line = bufRead.readLine();
	    output = new FileWriter(args[2]);
	    bw = new BufferedWriter(output);

	    starttime_sys = System.nanoTime();
	    starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
	    while (line != null) {
		first = bufRead.readLine();
		second = bufRead.readLine();
		Property p = model.createProperty(NS, line);
		model.createResource(first).addProperty(p, model.createResource(second));
		line = bufRead.readLine();
	    }
	    endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
	    endtime_sys = System.nanoTime();
	    cputime = (endtime_cpu - starttime_cpu) * 1e-9;
	    cputime = Math.round(cputime * 1000) * 1e-3;
	    walltime = (endtime_sys - starttime_sys) * 1e-9;
	    walltime = Math.round(walltime * 1000) * 1e-3;
	    bw.write("loading cputime: " + cputime + "\n");
	    bw.write("loading walltime: " + walltime + "\n");
	    bw.flush();
	    bufRead.close();
	} catch (Exception e) {
	    System.out.println("Exception encountered when reading in datafile:");
	    System.out.println(e);
	}
	System.out.println("Data loaded!");
	
	Iterator list = model.listStatements(null, null, (RDFNode)null);
	long count = 0;
	while (list.hasNext()) {
	    count ++;
	    list.next();
	    //System.out.println("    " + list.next());
	}
	//System.out.println("loaded facts = " + count);

	// computing
	try {
	    List rules = Rule.rulesFromURL("file:"+args[1]); 
	    Reasoner reasoner = new GenericRuleReasoner(rules);
	    InfModel inf = ModelFactory.createInfModel(reasoner, model);

	    if (args[4].compareTo("ff") == 0) {
		printTime(inf, null, query, null);
	    }
	    else if (args[4].compareTo("bf") == 0) {
		printTime(inf, r, query, null);
	    }
	    else if (args[4].compareTo("fb") == 0) {
		printTime(inf, null, query, r);
	    }
	    else {
		usage();
		System.exit(0);
	    }
	    bw.close();
	} catch(Exception e) {
	    System.out.println("Exception encountered when computing:");
	    System.out.println(e);
	}
	System.out.println("Processed datafile : " + args[0] );
	System.out.println("Processed rulefile : " + args[1] );
	//System.out.println("Times are recorded in: " + args[2]);
    }

    static void usage() {
	System.out.println("usage:");
	System.out.println("java Test <data_file> <rule_file> <result_file> <query> <pattern>");
	System.out.println("     query can be only one of {a, b1, b2}");
	System.out.println("     pattern can be only one of {ff, bf, fb}");
	System.exit(0);
    }
    
    static void printTime(InfModel inf, Resource r1, Property p, Resource r2) {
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
