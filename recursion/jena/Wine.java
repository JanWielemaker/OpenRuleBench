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

public class Wine {
    public static void main (String args[]) {
	if (args.length < 3) {
	    usage();
	}
	String NS = "";
	Model model = ModelFactory.createDefaultModel(); 
	Property query = model.createProperty(NS,"californiawine");

	// reading in test data
	try {
	    FileReader input = new FileReader(args[0]);
	    System.out.println("Reading datafile: " + args[0] + " ...");
	    BufferedReader bufRead = new BufferedReader(input);
	    String first, second, line = bufRead.readLine();
	    while (line != null) {
		first = bufRead.readLine();
		second = bufRead.readLine();
		Property p = model.createProperty(NS, line);
		model.createResource(first).addProperty(p, model.createResource(second));
		line = bufRead.readLine();
	    }
	    bufRead.close();
	} catch (Exception e) {
	    System.out.println("Exception encountered when reading in datafile:");
	    System.out.println(e);
	}
	System.out.println("Data loaded!");

	/*
	System.out.println("All statements in the model:");
	Iterator list = model.listStatements(null, null, (RDFNode)null);
	long count = 0;
	while (list.hasNext()) {
	    count ++;
	    //list.next();
	    System.out.println("    " + list.next());
	}
	System.out.println("count = " + count);
	*/
	// computing
	try {
	    FileWriter output = new FileWriter(args[2]);
	    BufferedWriter bufWrite = new BufferedWriter(output);
	    bufWrite.write(args[0] + "\n");
	    bufWrite.flush();
	    List rules = Rule.rulesFromURL("file:"+args[1]); 
	    Reasoner reasoner = new GenericRuleReasoner(rules);
	    InfModel inf = ModelFactory.createInfModel(reasoner, model);
	    printTime(inf, query, bufWrite);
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
	System.out.println("java Wine <data_file> <rule_file> <result_file>");
	System.exit(0);
    }
    
    static void printTime(InfModel inf, Property p, BufferedWriter bw) {
	long starttime_cpu, endtime_cpu, starttime_sys, endtime_sys;
	double cputime, walltime;
	ThreadMXBean tb_cpu = ManagementFactory.getThreadMXBean();
	starttime_sys = System.nanoTime();
	starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
	//inf.prepare();

	Iterator list = inf.listStatements(null, p, (RDFNode)null);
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
