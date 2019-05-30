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
	if (args.length < 2) {
	    usage();
	}
	try {
	    long starttime_cpu, endtime_cpu, starttime_sys, endtime_sys;
	    double usedtime_cpu, usedtime_sys;
	    ThreadMXBean tb_cpu = ManagementFactory.getThreadMXBean();
	    FileWriter output = new FileWriter(args[1]);
	    BufferedWriter bufWrite = new BufferedWriter(output);
	    
	    Reader source = new InputStreamReader(JOIN.class.getResourceAsStream("../"+args[0]));
	    final PackageBuilder builder = new PackageBuilder();
	    builder.addPackageFromDrl(source);
	    if (builder.hasErrors()) {
		System.out.println(builder.getErrors().toString());
		System.exit(0);
	    }
	    System.out.println("    Parsed rules from: " + args[0]);
	    
	    final RuleBase ruleBase = RuleBaseFactory.newRuleBase();
	    ruleBase.addPackage(builder.getPackage());
	    final StatefulSession session = ruleBase.newStatefulSession();
	    
	    // load test data
	    for (int i = 1; i <= 18; i ++) {
		session.insert(new DataClass1("p", "abcd"+i));
	    }

	    long count = 0;
	    for (Iterator it = session.iterateFactHandles(); it.hasNext(); ) {
		FactHandle factHandle = (FactHandle) it.next();
		count ++;
		//System.out.println(session.getObject(factHandle));
	    }
	    System.out.println("    Data loaded, with facts: " + count);

	    // computing
	    starttime_sys = System.nanoTime();
	    starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
	    session.fireAllRules();

	    QueryResults results = session.getQueryResults("selectQuery");
	    System.out.println("    Resultsize: " + results.size());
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
	System.out.println("java Test <rule_file> <result_file>");
	System.exit(0);
    }
    
    public static class DataClass1 {
	public String name;
	public String first;
	public DataClass1() {}
	public DataClass1(String nameIn, String firstIn) {
	    this.name   = nameIn;
	    this.first  = firstIn;
	}
	public String getName() {
	    return this.name;
	}
	public String getFirst() {
	    return this.first;
	}
	public String toString() {
	    return this.name + "(" + this.first + ").";
	}
    }	

    public static class DataClass5 {
	public String name;
	public String first;
	public String second;
	public String third;
	public String fouth;
	public String fifth;

	public DataClass5() {}
	public DataClass5(String nameIn, String firstIn, String secondIn, String thirdIn, String fouthIn, String fifthIn) {
	    this.name   = nameIn;
	    this.first  = firstIn;
	    this.second = secondIn;
	    this.third  = thirdIn;
	    this.fouth  = fouthIn;
	    this.fifth  = fifthIn;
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
	public String toString() {
	    return this.name + "(" + this.first + ", " + this.second + ", " + this.third + ", " + this.fouth + ", " + this.fifth + ").";
	}
    }	
}
