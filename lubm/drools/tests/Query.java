package tests;

import java.io.*;
import java.io.InputStreamReader;
import org.drools.RuleBase;
import org.drools.RuleBaseFactory;
import org.drools.StatefulSession;
import org.drools.compiler.PackageBuilder;
//import org.drools.FactHandle;
import org.drools.QueryResults;
//import org.drools.QueryResult;
//import java.util.Iterator;
import java.lang.management.ManagementFactory;
import java.lang.management.ThreadMXBean;

public class Query {
    public static void main (String args[]) {
	try {
	    if (args.length < 3) {
		System.out.println("usage: java Query <Rule File> <Data File> <Result File>");
		System.exit(0);
	    }
	    
	    FileWriter output = new FileWriter(args[2]);
	    BufferedWriter bufWrite = new BufferedWriter(output);
	    bufWrite.write("\n"+args[1] + "\n");
	    String[] str = args[0].split("\\.");
	    bufWrite.write(str[0]+"\n");
	    bufWrite.flush();
	    
	    long starttime_cpu, endtime_cpu, starttime_sys, endtime_sys;
	    double usedtime_cpu, usedtime_sys;
	    ThreadMXBean tb_cpu = ManagementFactory.getThreadMXBean();
	    
	    Reader source = new InputStreamReader(Query.class.getResourceAsStream("../"+args[0]));
	    final PackageBuilder builder = new PackageBuilder();
	    builder.addPackageFromDrl(source);
	    if (builder.hasErrors()) {
		System.out.println(builder.getErrors().toString());
		System.exit(0);
	    }
	    
	    final RuleBase ruleBase = RuleBaseFactory.newRuleBase();
	    ruleBase.addPackage(builder.getPackage());
	    final StatefulSession session = ruleBase.newStatefulSession();
	    
	    // load test data
	    starttime_sys = System.nanoTime();
	    starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
	    FileReader input = new FileReader(args[1]);
	    System.out.println(args[0]);
	    System.out.println("    Reading datafile: " + args[1] + " ...");
	    BufferedReader bufRead = new BufferedReader(input);
	    String pred = bufRead.readLine();
	    String first, second;
	    while (pred != null) {
		first = bufRead.readLine();
		if (first == null) first = "";
		second = bufRead.readLine();
		if (second == null) second = "";
		session.insert(new DataClass(pred, first, second));
		pred = bufRead.readLine();
	    }
	    endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
	    endtime_sys = System.nanoTime();
	    usedtime_cpu = (endtime_cpu - starttime_cpu) * 1e-9;
	    usedtime_sys = (endtime_sys - starttime_sys) * 1e-9;
	    bufWrite.write("loading cputime: " + usedtime_cpu + " sec.\n");
	    bufWrite.write("loading walltime: " + usedtime_sys + " sec.\n");
	    bufWrite.flush();
	    /*
	    System.out.println("Facts in memory:");
	    for (Iterator it = session.iterateFactHandles(); it.hasNext(); ) {
		FactHandle factHandle = (FactHandle) it.next();
		System.out.println(session.getObject(factHandle));
	    }

	    System.out.println("Select results:");
	    QueryResults results = session.getQueryResults("selectQuery");
	    System.out.println("ResultSize = " + results.size());
	    for (Iterator it = results.iterator(); it.hasNext(); ) {
		final QueryResult result = (QueryResult) it.next();
		DataClass d = (DataClass) result.get("data");
		System.out.println("  " + d);
	    }
	    */
	    starttime_sys = System.nanoTime();
	    starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
	    session.fireAllRules();
	    /*
	    System.out.println("==========After computation==========");
	    System.out.println("Facts in memory:");
	    for (Iterator it = session.iterateFactHandles(); it.hasNext(); ) {
		FactHandle factHandle = (FactHandle) it.next();
		System.out.println(session.getObject(factHandle));
	    }
	    System.out.println("Select results:");
	    */
	    QueryResults results = session.getQueryResults("selectQuery");
	    bufWrite.write("    ResultSize = " + results.size()+"\n");
	    /*
	    for (Iterator it = results.iterator(); it.hasNext(); ) {
		final QueryResult result = (QueryResult) it.next();
		DataClass d = (DataClass) result.get("data");
		System.out.println("  " + d);
	    }
	    */
	    endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
	    endtime_sys = System.nanoTime();
	    usedtime_cpu = (endtime_cpu - starttime_cpu) * 1e-9;
	    usedtime_sys = (endtime_sys - starttime_sys) * 1e-9;
	    bufWrite.write("computing cputime: " + usedtime_cpu + " sec.\n");
	    bufWrite.write("computing walltime: " + usedtime_sys + " sec.\n");
	    bufWrite.flush();
	    bufWrite.close();

	    session.dispose();
	} catch (Exception e) {
	    System.out.println(e);
	    System.exit(0);
	}
    }


    public static class DataClass {
	public String name;
	public String first;
	public String second;
	public DataClass() {}
	public DataClass(String nameIn, String firstIn, String secondIn) {
	    this.name   = nameIn;
	    this.first  = firstIn;
	    this.second = secondIn;
	}
	public String getName() {
	    return this.name;
	}
	public String getFirst() {
	    return this.first;
	}
	public String getSecond() {
	    return this.second;
	}
	public String toString() {
	    return this.name + "(" + this.first + ", " + this.second + ").";
	}
    }	
}


