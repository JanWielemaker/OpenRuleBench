import java.io.*;
import java.lang.management.ManagementFactory;
import java.lang.management.ThreadMXBean;

import com.hp.hpl.jena.rdf.model.*;
import com.hp.hpl.jena.rdf.model.Model;
import com.hp.hpl.jena.rdf.model.Statement;
import com.hp.hpl.jena.rdf.model.StmtIterator;

import com.hp.hpl.jena.sparql.util.StringUtils;

import com.hp.hpl.jena.query.Query;
import com.hp.hpl.jena.query.QueryExecution;
import com.hp.hpl.jena.query.QueryExecutionFactory;
import com.hp.hpl.jena.query.QueryFactory;
import com.hp.hpl.jena.query.ResultSetFormatter;

import com.hp.hpl.jena.sdb.Store;
import com.hp.hpl.jena.sdb.SDBFactory;
import com.hp.hpl.jena.sdb.store.StoreFactory;

import com.hp.hpl.jena.graph.GraphEvents;

public class TestBulk {
    public static void main (String args[]) {
	Writer outputWriter = null;
	File outputFile = new File("test_result_jena_database_updates");
	try {
	    outputWriter = new BufferedWriter(new FileWriter(outputFile));
	} catch (Exception e) {
	    System.out.println("Exception encountered while opening file writer:");
	    System.out.println(e);
	}

	try {
	    long starttime_cpu, endtime_cpu, starttime_sys, endtime_sys;
	    double usedtime_cpu, usedtime_sys;
	    ThreadMXBean tb_cpu = ManagementFactory.getThreadMXBean();

	    int[] fileSizes = new int[1];
	    fileSizes[0] = 500000;

	    outputWriter.write("Pattern = p(i)\n");
	    for (int j = 0; j < fileSizes.length; j ++) {
		outputWriter.write("    Number of tuples = " + fileSizes[j] + "\n");

		Store store = StoreFactory.create("sdb.ttl") ;
		store.getLoader().setChunkSize(1100000);
		store.getTableFormatter().create();
		Model model = SDBFactory.connectDefaultModel(store) ;
		Property p = model.createProperty("", "p");

		//System.out.println("Inserting ...");
		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
		model.notifyEvent(GraphEvents.startRead);
		for (int i = 1; i <= fileSizes[j]; i ++) {
		    model.createResource(Integer.toString(i)).
			addProperty(p, model.createResource(""));
		}
		model.notifyEvent(GraphEvents.finishRead);
		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = (endtime_cpu - starttime_cpu) * 1e-9;
		usedtime_sys = (endtime_sys - starttime_sys) * 1e-9;
		outputWriter.write("    Insert timesued_cpu = " + usedtime_cpu + " sec.\n");
		outputWriter.write("    Insert timesued_sys = " + usedtime_sys + " sec.\n");

		//System.out.println("Selecting ...");
		String queryString = StringUtils.join("\n", new String[]{
			"SELECT ?arg1 ?pred ?empty {", 
			"    ?arg1 ?pred ?empty .",
			"}"
		    });
		
		Query query = QueryFactory.create(queryString) ;
		query.serialize(System.out) ;
		System.out.println();
		
		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
		
		QueryExecution qExec = QueryExecutionFactory.create(query, model) ;
		ResultSetFormatter.out(System.out, qExec.execSelect(), query) ;
		qExec.close() ;
		
		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = (endtime_cpu - starttime_cpu) * 1e-9;
		usedtime_sys = (endtime_sys - starttime_sys) * 1e-9;
		outputWriter.write("    Select timesued_cpu = " + usedtime_cpu + " sec.\n");
		outputWriter.write("    Select timesued_sys = " + usedtime_sys + " sec.\n");
		
		//System.out.println("Deleting ...");
		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();

		StmtIterator iter = model.listStatements();
		model.notifyEvent(GraphEvents.startRead);
		while (iter.hasNext()) {
		    Statement tempStmt = iter.nextStatement();
		    System.out.println("tempStmt = " + tempStmt);
		    model.remove(tempStmt);
		    System.out.println("removed");
		}
		iter.close();
		model.notifyEvent(GraphEvents.finishRead);
		store.getTableFormatter().truncate();
		store.close();
		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = (endtime_cpu - starttime_cpu) * 1e-9;
		usedtime_sys = (endtime_sys - starttime_sys) * 1e-9;
		outputWriter.write("    Delete timesued_cpu = " + usedtime_cpu + " sec.\n");
		outputWriter.write("    Delete timesued_sys = " + usedtime_sys + " sec.\n");
	    }

	    outputWriter.write("Pattern = p(string_i)\n");
	    for (int j = 0; j < fileSizes.length; j ++) {
		outputWriter.write("    Number of tuples = " + fileSizes[j] + "\n");

		Store store = StoreFactory.create("sdb.ttl") ;
		store.getLoader().setChunkSize(1100000);
		store.getTableFormatter().create();
		Model model = SDBFactory.connectDefaultModel(store) ;
		Property p = model.createProperty("", "p");

		//System.out.println("Inserting ...");
		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
		model.notifyEvent(GraphEvents.startRead);
		for (int i = 1; i <= fileSizes[j]; i ++) {
		    model.createResource("string"+Integer.toString(i)).
			addProperty(p, model.createResource(""));
		}
		model.notifyEvent(GraphEvents.finishRead);
		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = (endtime_cpu - starttime_cpu) * 1e-9;
		usedtime_sys = (endtime_sys - starttime_sys) * 1e-9;
		outputWriter.write("    Insert timesued_cpu = " + usedtime_cpu + " sec.\n");
		outputWriter.write("    Insert timesued_sys = " + usedtime_sys + " sec.\n");

		//System.out.println("Selecting ...");
		String queryString = StringUtils.join("\n", new String[]{
			"SELECT ?arg1 ?pred ?empty {", 
			"    ?arg1 ?pred ?empty .",
			"}"
		    });
		
		Query query = QueryFactory.create(queryString) ;
		query.serialize(System.out) ;
		System.out.println();
		
		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
		
		QueryExecution qExec = QueryExecutionFactory.create(query, model) ;
		ResultSetFormatter.out(System.out, qExec.execSelect(), query) ;
		qExec.close() ;
		
		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = (endtime_cpu - starttime_cpu) * 1e-9;
		usedtime_sys = (endtime_sys - starttime_sys) * 1e-9;
		outputWriter.write("    Select timesued_cpu = " + usedtime_cpu + " sec.\n");
		outputWriter.write("    Select timesued_sys = " + usedtime_sys + " sec.\n");
		
		//System.out.println("Deleting ...");
		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();

		StmtIterator iter = model.listStatements();
		model.notifyEvent(GraphEvents.startRead);
		while (iter.hasNext()) {
		    Statement tempStmt = iter.nextStatement();
		    System.out.println("tempStmt = " + tempStmt);
		    model.remove(tempStmt);
		    System.out.println("removed");
		}
		iter.close();
		model.notifyEvent(GraphEvents.finishRead);
		store.getTableFormatter().truncate();
		store.close();
		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = (endtime_cpu - starttime_cpu) * 1e-9;
		usedtime_sys = (endtime_sys - starttime_sys) * 1e-9;
		outputWriter.write("    Delete timesued_cpu = " + usedtime_cpu + " sec.\n");
		outputWriter.write("    Delete timesued_sys = " + usedtime_sys + " sec.\n");
	    }


	    outputWriter.write("Pattern = p(i,string_i)\n");
	    for (int j = 0; j < fileSizes.length; j ++) {
		outputWriter.write("    Number of tuples = " + fileSizes[j] + "\n");

		Store store = StoreFactory.create("sdb.ttl") ;
		store.getLoader().setChunkSize(1100000);
		store.getTableFormatter().create();
		Model model = SDBFactory.connectDefaultModel(store) ;
		Property p = model.createProperty("", "p");

		//System.out.println("Inserting ...");
		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
		model.notifyEvent(GraphEvents.startRead);
		for (int i = 1; i <= fileSizes[j]; i ++) {
		    model.createResource(Integer.toString(i)).
			addProperty(p, model.createResource("string"+Integer.toString(i)));
		    model.createResource("string"+Integer.toString(i)).
			addProperty(p, model.createResource(Integer.toString(i)));
		}
		model.notifyEvent(GraphEvents.finishRead);
		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = (endtime_cpu - starttime_cpu) * 1e-9;
		usedtime_sys = (endtime_sys - starttime_sys) * 1e-9;
		outputWriter.write("    Insert timesued_cpu = " + usedtime_cpu + " sec.\n");
		outputWriter.write("    Insert timesued_sys = " + usedtime_sys + " sec.\n");

		//System.out.println("Selecting ...");
		String queryString = StringUtils.join("\n", new String[]{
			"SELECT ?arg1 ?pred ?empty {", 
			"    ?arg1 ?pred ?empty .",
			"}"
		    });
		
		Query query = QueryFactory.create(queryString) ;
		query.serialize(System.out) ;
		System.out.println();
		
		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
		
		QueryExecution qExec = QueryExecutionFactory.create(query, model) ;
		ResultSetFormatter.out(System.out, qExec.execSelect(), query) ;
		qExec.close() ;
		
		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = (endtime_cpu - starttime_cpu) * 1e-9;
		usedtime_sys = (endtime_sys - starttime_sys) * 1e-9;
		outputWriter.write("    Select timesued_cpu = " + usedtime_cpu + " sec.\n");
		outputWriter.write("    Select timesued_sys = " + usedtime_sys + " sec.\n");
		
		//System.out.println("Deleting ...");
		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();

		StmtIterator iter = model.listStatements();
		model.notifyEvent(GraphEvents.startRead);
		while (iter.hasNext()) {
		    Statement tempStmt = iter.nextStatement();
		    System.out.println("tempStmt = " + tempStmt);
		    model.remove(tempStmt);
		    System.out.println("removed");
		}
		iter.close();
		model.notifyEvent(GraphEvents.finishRead);
		store.getTableFormatter().truncate();
		store.close();
		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = (endtime_cpu - starttime_cpu) * 1e-9;
		usedtime_sys = (endtime_sys - starttime_sys) * 1e-9;
		outputWriter.write("    Delete timesued_cpu = " + usedtime_cpu + " sec.\n");
		outputWriter.write("    Delete timesued_sys = " + usedtime_sys + " sec.\n");
	    }
	} catch (Exception e) {
	    System.out.println("Exception encountered:");
	    System.out.println(e);
	}

	try {
	    outputWriter.close();
	} catch (Exception e) {
	    System.out.println("Exception encountered during writing to file");
	    System.out.println(e);
	}
    }
}
