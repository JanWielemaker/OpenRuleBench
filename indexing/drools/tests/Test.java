package tests;

import java.io.*;
import java.io.InputStreamReader;
import org.drools.RuleBase;
import org.drools.RuleBaseFactory;
import org.drools.StatefulSession;
import org.drools.compiler.PackageBuilder;
import org.drools.FactHandle;
import org.drools.base.RuleNameEqualsAgendaFilter;
import java.util.Iterator;

import java.lang.management.ManagementFactory;
import java.lang.management.ThreadMXBean;

public class Test {
    public static void main (String args[]) {
	try {
	    long starttime_cpu, endtime_cpu, starttime_sys, endtime_sys;
	    double usedtime_cpu, usedtime_sys;
	    ThreadMXBean tb_cpu = ManagementFactory.getThreadMXBean();

	    FileWriter output = new FileWriter("./result.txt");
            BufferedWriter bufWrite = new BufferedWriter(output);

	    //FileReader source = new FileReader("test.drl");
	    Reader source = new InputStreamReader(Test.class.getResourceAsStream("../test.drl"));

	    final PackageBuilder builder = new PackageBuilder();
	    builder.addPackageFromDrl(source);
	    if (builder.hasErrors()) {
		System.out.println(builder.getErrors().toString());
		System.exit(0);
	    }

	    final RuleBase ruleBase = RuleBaseFactory.newRuleBase();
	    ruleBase.addPackage(builder.getPackage());
	    final StatefulSession session = ruleBase.newStatefulSession();

	    int[] sizes = new int[5];
	    sizes[0] =   50000;
	    sizes[1] =  100000;
	    sizes[2] =  250000;
	    sizes[3] =  500000;
	    sizes[4] = 1000000;
	    for (int j = 0; j < sizes.length; j ++) {
		//System.out.println("Number of tuples = " + sizes[j]);
		//System.out.println("  pattern = p(1, i)");
		bufWrite.write("upper" + sizes[j] + "_pattern(1,i)\n");
		bufWrite.flush();
		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
		for (int i = 0; i < sizes[j]; i ++) {
		    session.insert(new ClassP(1, i));
		}
		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = (endtime_cpu - starttime_cpu) * 1e-9;
		usedtime_sys = (endtime_sys - starttime_sys) * 1e-9;
		//System.out.println("    Insert timesued_cpu = " + usedtime_cpu + " sec.");
		//System.out.println("    Insert timesued_sys = " + usedtime_sys + " sec.");
		bufWrite.write("inserting cputime: " + usedtime_cpu + "\n");
		bufWrite.write("inserting walltime: " + usedtime_sys + "\n");
		bufWrite.flush();
		/*
		  for (Iterator it = session.iterateFactHandles(); it.hasNext(); ) {
		  FactHandle factHandle = (FactHandle) it.next();
		  ClassP p = (ClassP) session.getObject(factHandle);
		  System.out.println(p);
		  }
		*/

		//System.out.println("Selecting ...");
		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
		session.fireAllRules(new RuleNameEqualsAgendaFilter("selectRule"));
		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = (endtime_cpu - starttime_cpu) * 1e-9;
		usedtime_sys = (endtime_sys - starttime_sys) * 1e-9;
		//System.out.println("    Select timesued_cpu = " + usedtime_cpu + " sec.");
		//System.out.println("    Select timesued_sys = " + usedtime_sys + " sec.");
		bufWrite.write("selecting cputime: " + usedtime_cpu + "\n");
		bufWrite.write("selecting walltime: " + usedtime_sys + "\n");
		bufWrite.flush();

		//System.out.println("Updating for deletRule to fire ...");
		for (Iterator it = session.iterateFactHandles(); it.hasNext(); ) {
		    FactHandle factHandle = (FactHandle) it.next();
		    ClassP p = (ClassP) session.getObject(factHandle);
		    session.update(factHandle,p);
		}
	    
		//System.out.println("Deleting ...");
		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
		session.fireAllRules(new RuleNameEqualsAgendaFilter("deleteRule"));
		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = (endtime_cpu - starttime_cpu) * 1e-9;
		usedtime_sys = (endtime_sys - starttime_sys) * 1e-9;
		//System.out.println("    Delete timesued_cpu = " + usedtime_cpu + " sec.");
		//System.out.println("    Delete timesued_sys = " + usedtime_sys + " sec.");
		bufWrite.write("deleting cputime: " + usedtime_cpu + "\n");
		bufWrite.write("deleting walltime: " + usedtime_sys + "\n");
		bufWrite.flush();

		//============================================================
		//System.out.println("  pattern = p(i, 1)");
		bufWrite.write("upper" + sizes[j] + "_pattern(i,1)\n");
		bufWrite.flush();

		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
		for (int i = 0; i < sizes[j]; i ++) {
		    session.insert(new ClassP(i, 1));
		}
		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = (endtime_cpu - starttime_cpu) * 1e-9;
		usedtime_sys = (endtime_sys - starttime_sys) * 1e-9;
		//System.out.println("    Insert timesued_cpu = " + usedtime_cpu + " sec.");
		//System.out.println("    Insert timesued_sys = " + usedtime_sys + " sec.");
		bufWrite.write("inserting cputime: " + usedtime_cpu + "\n");
		bufWrite.write("inserting walltime: " + usedtime_sys + "\n");
		bufWrite.flush();
		/*
		  for (Iterator it = session.iterateFactHandles(); it.hasNext(); ) {
		  FactHandle factHandle = (FactHandle) it.next();
		  ClassP p = (ClassP) session.getObject(factHandle);
		  System.out.println(p);
		  }
		*/

		//System.out.println("Selecting ...");
		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
		session.fireAllRules(new RuleNameEqualsAgendaFilter("selectRule"));
		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = (endtime_cpu - starttime_cpu) * 1e-9;
		usedtime_sys = (endtime_sys - starttime_sys) * 1e-9;
		//System.out.println("    Select timesued_cpu = " + usedtime_cpu + " sec.");
		//System.out.println("    Select timesued_sys = " + usedtime_sys + " sec.");
		bufWrite.write("selecting cputime: " + usedtime_cpu + "\n");
		bufWrite.write("selecting walltime: " + usedtime_sys + "\n");
		bufWrite.flush();
		
		//System.out.println("Updating for deletRule to fire ...");
		for (Iterator it = session.iterateFactHandles(); it.hasNext(); ) {
		    FactHandle factHandle = (FactHandle) it.next();
		    ClassP p = (ClassP) session.getObject(factHandle);
		    session.update(factHandle,p);
		}
	    
		//System.out.println("Deleting ...");
		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
		session.fireAllRules(new RuleNameEqualsAgendaFilter("deleteRule"));
		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = (endtime_cpu - starttime_cpu) * 1e-9;
		usedtime_sys = (endtime_sys - starttime_sys) * 1e-9;
		//System.out.println("    Delete timesued_cpu = " + usedtime_cpu + " sec.");
		//System.out.println("    Delete timesued_sys = " + usedtime_sys + " sec.");
		bufWrite.write("deleting cputime: " + usedtime_cpu + "\n");
		bufWrite.write("deleting walltime: " + usedtime_sys + "\n");
		bufWrite.flush();

		//============================================================
		//System.out.println("  pattern = p(i, i)");
		bufWrite.write("upper" + sizes[j] + "_pattern(i,i)\n");
		bufWrite.flush();

		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
		for (int i = 0; i < sizes[j]; i ++) {
		    session.insert(new ClassP(i, i));
		}
		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = (endtime_cpu - starttime_cpu) * 1e-9;
		usedtime_sys = (endtime_sys - starttime_sys) * 1e-9;
		//System.out.println("    Insert timesued_cpu = " + usedtime_cpu + " sec.");
		//System.out.println("    Insert timesued_sys = " + usedtime_sys + " sec.");
		bufWrite.write("inserting cputime: " + usedtime_cpu + "\n");
		bufWrite.write("inserting walltime: " + usedtime_sys + "\n");
		bufWrite.flush();
		/*
		  for (Iterator it = session.iterateFactHandles(); it.hasNext(); ) {
		  FactHandle factHandle = (FactHandle) it.next();
		  ClassP p = (ClassP) session.getObject(factHandle);
		  System.out.println(p);
		  }
		*/

		//System.out.println("Selecting ...");
		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
		session.fireAllRules(new RuleNameEqualsAgendaFilter("selectRule"));
		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = (endtime_cpu - starttime_cpu) * 1e-9;
		usedtime_sys = (endtime_sys - starttime_sys) * 1e-9;
		//System.out.println("    Select timesued_cpu = " + usedtime_cpu + " sec.");
		//System.out.println("    Select timesued_sys = " + usedtime_sys + " sec.");
		bufWrite.write("selecting cputime: " + usedtime_cpu + "\n");
		bufWrite.write("selecting walltime: " + usedtime_sys + "\n");
		bufWrite.flush();
		
		//System.out.println("Updating for deletRule to fire ...");
		for (Iterator it = session.iterateFactHandles(); it.hasNext(); ) {
		    FactHandle factHandle = (FactHandle) it.next();
		    ClassP p = (ClassP) session.getObject(factHandle);
		    session.update(factHandle,p);
		}
	    
		//System.out.println("Deleting ...");
		starttime_sys = System.nanoTime();
		starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
		session.fireAllRules(new RuleNameEqualsAgendaFilter("deleteRule"));
		endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
		endtime_sys = System.nanoTime();
		usedtime_cpu = (endtime_cpu - starttime_cpu) * 1e-9;
		usedtime_sys = (endtime_sys - starttime_sys) * 1e-9;
		//System.out.println("    Delete timesued_cpu = " + usedtime_cpu + " sec.");
		//System.out.println("    Delete timesued_sys = " + usedtime_sys + " sec.");
		bufWrite.write("deleting cputime: " + usedtime_cpu + "\n");
		bufWrite.write("deleting walltime: " + usedtime_sys + "\n");
		bufWrite.flush();
	    }

	    session.dispose();
	} catch (Exception e) {
	    System.out.println(e);
	    System.exit(0);
	}
    }

    public static class ClassP {
	private int first;
	private int second;
	public ClassP() {}
	public ClassP(int firstIn, int secondIn) {
	    this.first  = firstIn;
	    this.second = secondIn;
	}
	public int getFirst() {
	    return this.first;
	}
	public int getSecond() {
	    return this.second;
	}
	public String toString() {
	    return "p(" + this.first + ", " + this.second + ").";
	}
    }
}
