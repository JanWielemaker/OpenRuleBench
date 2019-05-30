import java.io.BufferedReader;
import java.io.FileReader;
import java.lang.management.ManagementFactory;
import java.lang.management.ThreadMXBean;
import java.util.Iterator;
import java.util.List;
import com.hp.hpl.jena.rdf.model.InfModel;
import com.hp.hpl.jena.rdf.model.Model;
import com.hp.hpl.jena.rdf.model.ModelFactory;
import com.hp.hpl.jena.rdf.model.Property;
import com.hp.hpl.jena.rdf.model.RDFNode;
import com.hp.hpl.jena.reasoner.*;
import com.hp.hpl.jena.reasoner.rulesys.Rule;
import com.hp.hpl.jena.reasoner.rulesys.GenericRuleReasoner;

public class TestAllDirectAdjectiveClusters_topDown {
    public static void main (String args[]) {
      String NS = "";
      Model model = ModelFactory.createDefaultModel(); 
      Property s = model.createProperty(NS,"s");
      Property sim = model.createProperty(NS,"sim");
      Property testAllAdjectiveClusters = model.createProperty(NS,"testAllAdjectiveClusters");
      try {
          FileReader input = new FileReader("../data/wn_s.pl");
          //System.out.println("Reading datafile: " + "wn_s.pl" + " ...");
          BufferedReader bufRead = new BufferedReader(input);
          String line = bufRead.readLine();
          String first, second;
          while (line != null) {
            try{
              String[] argsS = ( line.substring(2,line.length()-2) ).split(",");
              first = argsS[0];
            second = argsS[2].substring(1,argsS[2].length()-1);
            model.createResource(first).addProperty(s, model.createResource(second));
            }catch(Exception e){e.printStackTrace();}
            line = bufRead.readLine();
          }
      } catch (Exception e) { System.out.println("Exception encountered when reading in datafile: " + e);}
      try {
          FileReader input = new FileReader("../data/wn_sim.pl");
          //System.out.println("Reading datafile: " + "wn_sim.pl" + " ...");
          BufferedReader bufRead = new BufferedReader(input);
          String line = bufRead.readLine();
          String first, second;
          while (line != null) {
            try{
              String[] argsS = ( line.substring(4,line.length()-2) ).split(",");
              first = argsS[0];
              second = argsS[1];
            model.createResource(first).addProperty(sim, model.createResource(second));
            }catch(Exception e){e.printStackTrace();}
            line = bufRead.readLine();
          }
      } catch (Exception e) { System.out.println("Exception encountered when reading in datafile: " + e);}
      //System.out.println("Data loaded!");
      
      //System.out.println("testAllAdjectiveClusters:");
      //List rules = Rule.rulesFromURL("file:testAllAdjectiveClusters.rules"); 
      List rules = Rule.parseRules("[ruleFortestAllAdjectiveClusters: (?Word1 testAllAdjectiveClusters ?Word2) <-  (?Synset_id1 s ?Word1), (?Synset_id1 sim ?Synset_id2), (?Synset_id2 s ?Word2)]");
      Reasoner reasoner = new GenericRuleReasoner(rules);
      InfModel inf = ModelFactory.createInfModel(reasoner, model);
      printTime(inf,testAllAdjectiveClusters);
    }

    static void printTime(InfModel inf, Property p) {
      long starttime_cpu, endtime_cpu, starttime_sys, endtime_sys;
      double usedtime_cpu, usedtime_sys;
      ThreadMXBean tb_cpu = ManagementFactory.getThreadMXBean();
      starttime_sys = System.nanoTime();
      starttime_cpu = tb_cpu.getCurrentThreadCpuTime();
      inf.prepare();
      Iterator list = inf.listStatements(null, p, (RDFNode)null);
      int count = 0;
      while (list.hasNext()) {
          list.next();
          //System.out.println("    " + list.next());
          //count++;
      }
      //System.out.println("Number of solutions: " + count);
      endtime_cpu = tb_cpu.getCurrentThreadCpuTime();
      endtime_sys = System.nanoTime();
      usedtime_cpu = (endtime_cpu - starttime_cpu) * 1e-9;
      usedtime_sys = (endtime_sys - starttime_sys) * 1e-9;
      //System.out.println("    Cpu time  = " + usedtime_cpu + " sec.");
      System.out.println("real: " + usedtime_sys);
      /*
      System.out.println("Statements:");
      Iterator list = inf.listStatements();
      while (list.hasNext()) {
          System.out.println("    " + list.next());
      }
      */
    }
}
