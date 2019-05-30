package tests;

import java.io.*;
import java.io.InputStreamReader;
import org.drools.RuleBase;
import org.drools.RuleBaseFactory;
import org.drools.StatefulSession;
import org.drools.compiler.PackageBuilder;
import org.drools.FactHandle;
import java.util.Iterator;
import java.lang.management.ManagementFactory;
import java.lang.management.ThreadMXBean;

public class Test {
    public static void main (String args[]) {
	if (args.length < 3) {
	    usage();
	}
	
	long starttime_cpu, endtime_cpu, starttime_sys, endtime_sys;
	double cputime, walltime;
	ThreadMXBean tb_cpu = ManagementFactory.getThreadMXBean();
	// create rulebase
	try {
	    FileWriter output = new FileWriter(args[2]);
	    BufferedWriter bufWrite = new BufferedWriter(output);
	    bufWrite.write(args[0] + "\n");
	    bufWrite.flush();

	    System.out.println("reading rulefile: " + args[1] + " ...");
	    Reader source = new InputStreamReader(Test.class.getResourceAsStream(args[1]));
	    final PackageBuilder builder = new PackageBuilder();
	    builder.addPackageFromDrl(source);
	    if (builder.hasErrors()) {
		System.out.println(builder.getErrors().toString());
		System.exit(0);
	    }
	    
	    final RuleBase ruleBase = RuleBaseFactory.newRuleBase();
	    ruleBase.addPackage(builder.getPackage());
	    final StatefulSession session = ruleBase.newStatefulSession();

	    // loading datafile
	    System.out.println("reading datafile: " + args[0] + " ...");
	    FileReader input = new FileReader(args[0]);
	    starttime_sys = System.nanoTime();
	    starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
	    BufferedReader bufRead = new BufferedReader(input);
	    String first, second, line = bufRead.readLine();
	    while (line != null) {
		if (line.compareTo("move") == 0) {
		    first = bufRead.readLine();
		    second = bufRead.readLine();
		    session.insert(new Move(first, second));
		}
		else if (line.compareTo("par") == 0) {
		    first = bufRead.readLine();
		    second = bufRead.readLine();
		    session.insert(new ClassPar(first, second));
		}
		else if (line.compareTo("sib") == 0) {
		    first = bufRead.readLine();
		    second = bufRead.readLine();
		    session.insert(new ClassSib(first, second));
		}
		line = bufRead.readLine();
	    }
	    endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
	    endtime_sys = System.nanoTime();
	    cputime = (endtime_cpu - starttime_cpu) * 1e-9;
	    cputime = Math.round(cputime * 1000) * 1e-3;
	    walltime = (endtime_sys - starttime_sys) * 1e-9;
	    walltime = Math.round(walltime * 1000) * 1e-3;
	    bufWrite.write("loading cputime: " + cputime + "\n");
	    bufWrite.write("loading walltime: " + walltime + "\n");
	    bufWrite.flush();

	    System.out.println("loading cputime: " + cputime);
	    System.out.println("loading walltime: " + walltime);
	    /*
	    System.out.print("Facts in memory:");
	    long count = 0;
	    for (Iterator it = session.iterateFactHandles(); it.hasNext(); ) {
		FactHandle factHandle = (FactHandle) it.next();
		count ++;
		//System.out.println(session.getObject(factHandle));
	    }
	    System.out.println(count);
	    */
	    // computing
	    System.out.println("calculating ...");
	    starttime_sys = System.nanoTime();
	    starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
	    session.fireAllRules();
	    endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
	    endtime_sys = System.nanoTime();
	    cputime = (endtime_cpu - starttime_cpu) * 1e-9;
	    cputime = Math.round(cputime * 1000) * 1e-3;
	    walltime = (endtime_sys - starttime_sys) * 1e-9;
	    walltime = Math.round(walltime * 1000) * 1e-3;
	    bufWrite.write("computing cputime: " + cputime + "\n");
	    bufWrite.write("computing walltime: " + walltime + "\n");
	    bufWrite.flush();

	    System.out.println("computing cputime: " + cputime);
	    System.out.println("computing walltime: " + walltime);
	    /*
	    System.out.print("Derived facts in memory:");
	    long count1 = 0;
	    for (Iterator it = session.iterateFactHandles(); it.hasNext(); ) {
		FactHandle factHandle = (FactHandle) it.next();
		count1 ++;
		//System.out.println(session.getObject(factHandle));
	    }
	    System.out.println(count1);
	    */
	    bufWrite.close();
	    session.dispose();
	} catch (Exception e) {
	    System.out.println("Exception encountered when computing:");
	    System.out.println(e);
	    System.exit(0);
	}
    }

    static void usage() {
	System.out.println("usage:");
	System.out.println("java Test <data_file> <rule_file> <result_file>");
	System.exit(0);
    }

    public static class General {
	private String first;
	private String second;
	public General() {}
	public General(String firstIn, String secondIn) {
	    this.first  = firstIn;
	    this.second = secondIn;
	}
	public String getFirst() {
	    return this.first;
	}
	public String getSecond() {
	    return this.second;
	}
    }

    public static class ClassSG2 extends General{
	public ClassSG2() {
	    super();   
	}
	public ClassSG2(String firstIn, String secondIn) {
	    super(firstIn, secondIn);
	}
	public String toString() {
	    return "sg2(" + this.getFirst() + ", " + this.getSecond() + ").";
	}
    }

    public static class ClassPar extends General{
	public ClassPar() {
	    super();   
	}
	public ClassPar(String firstIn, String secondIn) {
	    super(firstIn, secondIn);
	}
	public String toString() {
	    return "par(" + this.getFirst() + ", " + this.getSecond() + ").";
	}
    }

    public static class ClassSib extends General{
	public ClassSib() {
	    super();
	}
	public ClassSib(String firstIn, String secondIn) {
	    super(firstIn, secondIn);
	}
	public String toString() {
	    return "sib(" + this.getFirst() + ", " + this.getSecond() + ").";
	}
    }

    public static class ClassSG extends General {
	public ClassSG() {
	    super();
	}
	public ClassSG(String firstIn, String secondIn) {
	    super(firstIn, secondIn);
	}
	public String toString() {
	    return "sg(" + this.getFirst() + ", " + this.getSecond() + ").";
	}
    }

    public static class ClassTC extends General {
	public ClassTC() {
	    super();
	}
	public ClassTC(String firstIn, String secondIn) {
	    super(firstIn, secondIn);
	}
	public String toString() {
	    return "tc(" + this.getFirst() + ", " + this.getSecond() + ").";
	}
    }

    public static class ClassNonSG extends General {
	public ClassNonSG() {
	    super();
	}
	public ClassNonSG(String firstIn, String secondIn) {
	    super(firstIn, secondIn);
	}
	public String toString() {
	    return "nonsg(" + this.getFirst() + ", " + this.getSecond() + ").";
	}
    }

    public static class Move extends General {
	public Move() {
	    super();
	}
	public Move(String firstIn, String secondIn) {
	    super(firstIn, secondIn);
	}
	public String toString() {
	    return "move(" + this.getFirst() + ", " + this.getSecond() + ").";
	}
    }

    public static class Win {
	private String first;
	public Win() {}
	public Win(String firstIn) {
	    this.first  = firstIn;
	}
	public String getFirst() {
	    return this.first;
	}
	public String toString() {
	    return "win(" + this.getFirst() + ").";
	}
    }
}
