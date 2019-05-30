package tests;

import java.io.*;
import java.io.InputStreamReader;
import org.drools.RuleBase;
import org.drools.RuleBaseFactory;
import org.drools.StatefulSession;
import org.drools.compiler.PackageBuilder;
import org.drools.FactHandle;
import org.drools.QueryResults;
import org.drools.QueryResult;
import java.util.Iterator;
import java.lang.management.ManagementFactory;
import java.lang.management.ThreadMXBean;

public class JOIN {
    public static void main (String args[]) {
	if (args.length < 3) {
	    usage();
	}
	try {
	    long starttime_cpu, endtime_cpu, starttime_sys, endtime_sys;
	    double usedtime_cpu, usedtime_sys;
	    ThreadMXBean tb_cpu = ManagementFactory.getThreadMXBean();
	    FileReader input = new FileReader(args[0]);
	    BufferedReader bufRead = new BufferedReader(input);
	    FileWriter output = new FileWriter(args[2]);
	    BufferedWriter bufWrite = new BufferedWriter(output);
	    
	    Reader source = new InputStreamReader(JOIN.class.getResourceAsStream("../"+args[1]));
	    final PackageBuilder builder = new PackageBuilder();
	    builder.addPackageFromDrl(source);
	    if (builder.hasErrors()) {
		System.out.println(builder.getErrors().toString());
		System.exit(0);
	    }
	    System.out.println("parsed rules from: " + args[1]);
	    
	    final RuleBase ruleBase = RuleBaseFactory.newRuleBase();
	    ruleBase.addPackage(builder.getPackage());
	    final StatefulSession session = ruleBase.newStatefulSession();
	    
	    // load test data
	    starttime_sys = System.nanoTime();
	    starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
	    System.out.println("    Reading datafile: " + args[0] + " ...");
	    String line = bufRead.readLine();
	    String first, second, third, fouth, fifth, sixth;
	    while (line != null) {
		first = bufRead.readLine();
		second = bufRead.readLine();
		third = bufRead.readLine();
		fouth = bufRead.readLine();
		fifth = bufRead.readLine();
		sixth = bufRead.readLine();
		session.insert(new DataClass(line, first, second, third, fouth, fifth, sixth));
		line = bufRead.readLine();
	    }
	    endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
	    endtime_sys = System.nanoTime();
	    usedtime_cpu = (endtime_cpu - starttime_cpu) * 1e-9;
	    usedtime_sys = (endtime_sys - starttime_sys) * 1e-9;
	    System.out.println("    Data loading timesued_cpu = " + usedtime_cpu + " sec.");
	    System.out.println("    Data loading timesued_sys = " + usedtime_sys + " sec.");
	    bufWrite.write("loading cputime: " + usedtime_cpu + "\n");
	    bufWrite.write("loading walltime: " + usedtime_sys + "\n");
	    bufWrite.flush();

	    //System.out.println("Facts in memory:");
	    long count = 0;
	    for (Iterator it = session.iterateFactHandles(); it.hasNext(); ) {
		FactHandle factHandle = (FactHandle) it.next();
		count ++;
		//System.out.println(session.getObject(factHandle));
	    }
	    System.out.println("data loaded!");
	    System.out.println("count = " + count);

	    // computing
	    starttime_sys = System.nanoTime();
	    starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
	    session.fireAllRules();

	    QueryResults results = session.getQueryResults("selectQuery");
	    System.out.println("resultSize: " + results.size());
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
	    System.out.println("    Computing timesued_cpu = " + usedtime_cpu + " sec.");
	    System.out.println("    Computing timesued_sys = " + usedtime_sys + " sec.");
	    bufWrite.write("computing cputime: " + usedtime_cpu + "\n");
	    bufWrite.write("computing walltime: " + usedtime_sys + "\n");
	    bufWrite.close();
	    session.dispose();
	} catch (Exception e) {
	    System.out.println(e);
	    System.exit(0);
	}
    }

    static void usage() {
	System.out.println("usage:");
	System.out.println("java Test <data_file> <rule_file> <result_file>");
	System.exit(0);
    }
    
    public static class DataClass {
	public String name;
	public String first;
	public String second;
	public String third;
	public String fouth;
	public String fifth;
	public String sixth;

	public DataClass() {}
	public DataClass(String nameIn, String firstIn, String secondIn, 
			 String thirdIn, String fouthIn, String fifthIn, String sixthIn) {
	    this.name   = nameIn;
	    this.first  = firstIn;
	    this.second = secondIn;
	    this.third  = thirdIn;
	    this.fouth  = fouthIn;
	    this.fifth  = fifthIn;
	    this.sixth  = sixthIn;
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
	public String getThird() {
	    return this.third;
	}
	public String getFouth() {
	    return this.fouth;
	}
	public String getFifth() {
	    return this.fifth;
	}
	public String getSixth() {
	    return this.sixth;
	}
	public String toString() {
	    return this.name + "(" + this.first + ", " + this.second + ", " + this.third + ", " + 
		this.fouth + ", " + this.fifth + ").";
	}
    }	
}
