import com.hp.hpl.jena.query.*;
import com.hp.hpl.jena.rdf.model.Model;
import com.hp.hpl.jena.rdf.model.ModelFactory;
import com.hp.hpl.jena.rdf.model.*;
import com.hp.hpl.jena.sparql.util.StringUtils;

import java.lang.management.ManagementFactory;
import java.lang.management.ThreadMXBean;
import java.io.*;

public class Test extends Object {
    public static void main (String args[]) {
	BufferedWriter outputWriter = null;
	File outputFile = new File("result.txt");
	try {
	    outputWriter = new BufferedWriter(new FileWriter(outputFile));
	} catch (Exception e) {
	}

	try {
	    // time function
	    long starttime_cpu, endtime_cpu, starttime_sys, endtime_sys;
	    double usedtime_cpu, usedtime_sys;
	    ThreadMXBean tb_cpu = ManagementFactory.getThreadMXBean();

	    int[] fileSizes = new int[5];
	    fileSizes[0] = 50000;
	    fileSizes[1] = 100000;
	    fileSizes[2] = 250000;
	    fileSizes[3] = 500000;
	    fileSizes[4] = 1000000;
	    
	    for (int j = 0; j < fileSizes.length; j ++) {
		outputWriter.write("upper" + fileSizes[j] + "_pattern(1,i)\n");
		outputWriter.flush();
		
		Model model = ModelFactory.createDefaultModel();
		Property p = model.createProperty("", "p");

		// inserts
		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();

		for (int i = 1; i <= fileSizes[j]; i ++) {
		    model.createResource(Integer.toString(1)).
			addProperty(p, model.createResource(Integer.toString(i)));
		}
		
		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = Math.round((endtime_cpu - starttime_cpu) * 1e-6) * 1e-3;
		usedtime_sys = Math.round((endtime_sys - starttime_sys) * 1e-6) * 1e-3;
		outputWriter.write("inserting cputime: " + usedtime_cpu + "\n");
		outputWriter.write("inserting walltime: " + usedtime_sys + "\n");
		
		// query time
		String queryString = StringUtils.join("\n", new String[]{
			"SELECT ?arg1 ?pred ?arg2 {", 
			"    ?arg1 ?pred ?arg2 .",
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
		usedtime_cpu = Math.round((endtime_cpu - starttime_cpu) * 1e-6) * 1e-3;
		usedtime_sys = Math.round((endtime_sys - starttime_sys) * 1e-6) * 1e-3;
		outputWriter.write("selecting cputime: " + usedtime_cpu + "\n");
		outputWriter.write("selecting walltime: " + usedtime_sys + "\n");
		outputWriter.flush();
		
		// deleting
		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
		try {
		    Model modelToDelete = ModelFactory.createDefaultModel();
		    modelToDelete.add(model);
		    
		    StmtIterator iter = model.listStatements();
		    while (iter.hasNext()) {
			Statement tempStmt = iter.nextStatement();
			//System.out.println("    removing " + tempStmt);
			modelToDelete.remove(tempStmt);
		    }
		} catch (Exception e) {
		    System.out.println(e);
		}

		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = Math.round((endtime_cpu - starttime_cpu) * 1e-6) * 1e-3;
		usedtime_sys = Math.round((endtime_sys - starttime_sys) * 1e-6) * 1e-3;
		outputWriter.write("deleting cputime: " + usedtime_cpu + "\n");
		outputWriter.write("deleting walltime: " + usedtime_sys + "\n");
		outputWriter.flush();
	    }

	    for (int j = 0; j < fileSizes.length; j ++) {
		outputWriter.write("upper" + fileSizes[j] + "_pattern(i,1)\n");

		Model model = ModelFactory.createDefaultModel();
		Property p = model.createProperty("", "p");

		// select time
		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
	    
		for (int i = 1; i <= fileSizes[j]; i ++) {
		    model.createResource(Integer.toString(i)).
			addProperty(p, model.createResource(Integer.toString(1)));
		}
	    
		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = Math.round((endtime_cpu - starttime_cpu) * 1e-6) * 1e-3;
		usedtime_sys = Math.round((endtime_sys - starttime_sys) * 1e-6) * 1e-3;
		outputWriter.write("inserting cputime: " + usedtime_cpu + "\n");
		outputWriter.write("inserting walltime: " + usedtime_sys + "\n");
		outputWriter.flush();

		// query time
		String queryString = StringUtils.join("\n", new String[]{
			"SELECT ?arg1 ?pred ?arg2 {", 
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
		usedtime_cpu = Math.round((endtime_cpu - starttime_cpu) * 1e-6) * 1e-3;
		usedtime_sys = Math.round((endtime_sys - starttime_sys) * 1e-6) * 1e-3;
		outputWriter.write("selecting cputime: " + usedtime_cpu + "\n");
		outputWriter.write("selecting walltime: " + usedtime_sys + "\n");
		outputWriter.flush();

		// deleting
		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
		try {
		    Model modelToDelete = ModelFactory.createDefaultModel();
		    modelToDelete.add(model);
		    
		    StmtIterator iter = model.listStatements();
		    while (iter.hasNext()) {
			Statement tempStmt = iter.nextStatement();
			//System.out.println("    removing " + tempStmt);
			modelToDelete.remove(tempStmt);
		    }
		} catch (Exception e) {
		    System.out.println(e);
		}

		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = Math.round((endtime_cpu - starttime_cpu) * 1e-6) * 1e-3;
		usedtime_sys = Math.round((endtime_sys - starttime_sys) * 1e-6) * 1e-3;
		outputWriter.write("deleting cputime: " + usedtime_cpu + "\n");
		outputWriter.write("deleting walltime: " + usedtime_sys + "\n");
		outputWriter.flush();
	    }

	    for (int j = 0; j < fileSizes.length; j ++) {
		outputWriter.write("upper" + fileSizes[j] + "_pattern(i,i)\n");

		Model model = ModelFactory.createDefaultModel();
		Property p = model.createProperty("", "p");

		// select time
		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
	    
		for (int i = 1; i <= fileSizes[j]; i ++) {
		    model.createResource(Integer.toString(i)).
			addProperty(p, model.createResource(Integer.toString(i)));
		}
	    
		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = Math.round((endtime_cpu - starttime_cpu) * 1e-6) * 1e-3;
		usedtime_sys = Math.round((endtime_sys - starttime_sys) * 1e-6) * 1e-3;
		outputWriter.write("inserting cputime: " + usedtime_cpu + "\n");
		outputWriter.write("inserting walltime: " + usedtime_sys + "\n");
		outputWriter.flush();

		// query time
		String queryString = StringUtils.join("\n", new String[]{
			"SELECT ?arg1 ?pred ?arg2 {", 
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
		usedtime_cpu = Math.round((endtime_cpu - starttime_cpu) * 1e-6) * 1e-3;
		usedtime_sys = Math.round((endtime_sys - starttime_sys) * 1e-6) * 1e-3;
		outputWriter.write("selecting cputime: " + usedtime_cpu + "\n");
		outputWriter.write("selecting walltime: " + usedtime_sys + "\n");
		outputWriter.flush();

		// deleting
		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
		try {
		    Model modelToDelete = ModelFactory.createDefaultModel();
		    modelToDelete.add(model);
		    
		    StmtIterator iter = model.listStatements();
		    while (iter.hasNext()) {
			Statement tempStmt = iter.nextStatement();
			//System.out.println("    removing " + tempStmt);
			modelToDelete.remove(tempStmt);
		    }
		} catch (Exception e) {
		    System.out.println(e);
		}

		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = Math.round((endtime_cpu - starttime_cpu) * 1e-6) * 1e-3;
		usedtime_sys = Math.round((endtime_sys - starttime_sys) * 1e-6) * 1e-3;
		outputWriter.write("deleting cputime: " + usedtime_cpu + "\n");
		outputWriter.write("deleting walltime: " + usedtime_sys + "\n");
		outputWriter.flush();
	    }
	} catch (Exception e) {
	}
	
	try {
	    outputWriter.close();
	} catch (Exception e) {
	}
    }
}
