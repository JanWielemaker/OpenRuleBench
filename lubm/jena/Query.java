import java.io.*;
import java.util.*;
import java.lang.management.ManagementFactory;
import java.lang.management.ThreadMXBean;

import com.hp.hpl.jena.rdf.model.*;
//import com.hp.hpl.jena.ontology.OntModel;
import com.hp.hpl.jena.util.FileManager;

import com.hp.hpl.jena.reasoner.*;
import com.hp.hpl.jena.reasoner.rulesys.Rule;
import com.hp.hpl.jena.reasoner.rulesys.GenericRuleReasoner;

public class Query {
    public static void main (String args[]) {
	String UB = "http://www.lehigh.edu/%7Ezhp2/2004/0401/univ-bench.owl#";
    //String RDF = "http://www.w3.org/1999/02/22-rdf-syntax-ns#";
	Model model = ModelFactory.createDefaultModel();	
	String queryname="";


	try {
		if (args[1].equals("Query1")||args[1].equals("Query2")||args[1].equals("Query9"))
			queryname = args[1];
		else throw new IllegalArgumentException("please specify which query you want to execute: query1 or query2 or query9?");

		String dirname = "../data_owl/";
	    File dir = new File(dirname);
	    String[] files;
		FileWriter output = new FileWriter(args[2]);
		BufferedWriter bufWrite = new BufferedWriter(output);
	    
	    if (args[0].equals("1")){
		    FilenameFilter filter = new FilenameFilter() {
		        public boolean accept(File dir, String name) {
		            return ( name.charAt(11) == '_' && name.charAt(10) == '0');
		        }
		    };
		    files = dir.list(filter);
		    bufWrite.write("data_1_univ \n");
	    } else if (args[0].equals("10")){
		    FilenameFilter filter = new FilenameFilter() {
		        public boolean accept(File dir, String name) {
		            return (name.startsWith("_",11));
		        }
		    };
		    files = dir.list(filter);
		    bufWrite.write("data_10_univs \n");
	    } else if (args[0].equals("50")){
		    FilenameFilter filter = new FilenameFilter() {
		        public boolean accept(File dir, String name) {
		            return (name.startsWith("_",11)||name.startsWith("_",12));
		        }
		    };
		    files = dir.list(filter);
	    	bufWrite.write("data_50_univs \n");
	    }
	    else throw new IllegalArgumentException("please specify this is for 10 univs or 50 univs");
	    bufWrite.write(queryname + "\n");
	    bufWrite.flush();
	    
	    try{
		    if (files == null) {
		        // Either dir does not exist or is not a directory
			     throw new Exception(
	                     "cannot find the files specified");	    	
		    } else {
		        for (int i=0; i<files.length; i++) {
		            String filename = files[i];
		            //System.out.println("loading " + filename );
		            
		            InputStream in = FileManager.get().open( dirname+filename );
		            if (in == null) {
		            	throw new IllegalArgumentException(
		            			"File: " + filename + " not found in "+dirname);
		            } 
//		            else System.out.println(filename + " loaded");
	
		            model.read(in, UB);
		        }
		    }
//		 model.write(System.out);

		} catch (Exception e) {
		    System.out.println("Exception encountered when reading in datafile:");
		    System.out.println(e);
		}
		
	System.out.println("Data loaded!");

	List rules = Rule.rulesFromURL("file:"+queryname+".rules"); 
	Reasoner reasoner = new GenericRuleReasoner(rules);
	InfModel inf = ModelFactory.createInfModel(reasoner, model);
	String new_q= queryname.replace('Q','q');
	System.out.println(new_q);
	Property query = model.createProperty("", new_q);
	printTime(inf, query, bufWrite);
	bufWrite.close();
    } catch (Exception e) {
	    System.out.println("Exception encountered when writing result file:");
	    System.out.println(e);
	}
    
    }

    static void printTime(InfModel inf, Property p, BufferedWriter bw){
	long starttime_cpu, endtime_cpu, starttime_sys, endtime_sys;
	double usedtime_cpu, usedtime_sys;
	ThreadMXBean tb_cpu = ManagementFactory.getThreadMXBean();
	starttime_sys = System.nanoTime();
	starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
	inf.prepare();
	Iterator list = inf.listStatements(null, p, (RDFNode)null);
	int num=0;
	while (list.hasNext()) {
	    list.next();
	    num++;
	}
	try{
		bw.write("    Number of Solutions = " + num + "\n");
		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = (endtime_cpu - starttime_cpu) * 1e-9;
		usedtime_sys = (endtime_sys - starttime_sys) * 1e-9;
		bw.write("computing cputime: " + usedtime_cpu + " sec.\n");
		bw.write("computing walltime: " + usedtime_sys + " sec.\n\n");
		bw.flush();	
	} catch (Exception e) {
	    System.out.println("Exception encountered when writing result:");
	    System.out.println(e);
	}
	
    }
}
