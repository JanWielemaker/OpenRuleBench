import java.io.*;
import com.hp.hpl.jena.rdf.model.*;
import com.hp.hpl.jena.rdf.model.Model;

public class DataFormat {
    public static void main (String args[]) {
	String NS = "http://test.org/";
	Model model = ModelFactory.createDefaultModel(); 

	Property ant = model.createProperty(NS, "ant");
	Property ent = model.createProperty(NS, "ent");
	Property g = model.createProperty(NS, "g");
	Property hyp = model.createProperty(NS, "hyp");
	Property mm = model.createProperty(NS, "mm");
	Property s = model.createProperty(NS, "s");
	Property sim = model.createProperty(NS, "sim");
	
	if (args.length < 2) {
	    System.out.println("usage:");
	    System.out.println("java DataFormat <data_file> <formatted_data_file>");
	    System.exit(0);
	}

	// reading in test data
	try {
	    FileReader input = new FileReader(args[0]);
	    //System.out.println("Reading datafile: " + args[0] + " ...");
	    BufferedReader bufRead = new BufferedReader(input);
	    String first, second, line = bufRead.readLine();
	    while (line != null) {
		first = bufRead.readLine();
		second = bufRead.readLine();
		if (line.compareTo("ant") == 0) {
		    model.createResource(NS+first).addProperty(ant, model.createResource(NS+second));
		} 
		else if (line.compareTo("ent") == 0) {
		    model.createResource(NS+first).addProperty(ent, model.createResource(NS+second));
		}
		else if (line.compareTo("hyp") == 0) {
		    model.createResource(NS+first).addProperty(hyp, model.createResource(NS+second));
		}
		else if (line.compareTo("g") == 0) {
		    model.createResource(NS+first).addProperty(g, model.createResource(NS+second));
		}
		else if (line.compareTo("mm") == 0) {
		    model.createResource(NS+first).addProperty(mm, model.createResource(NS+second));
		}
		else if (line.compareTo("s") == 0) {
		    model.createResource(NS+first).addProperty(s, model.createResource(NS+second));
		}
		else if (line.compareTo("sim") == 0) {
		    model.createResource(NS+first).addProperty(sim, model.createResource(NS+second));
		}
		line = bufRead.readLine();
	    }
	    bufRead.close();
	} catch (Exception e) {
	    System.out.println("Exception encountered when reading in datafile:");
	    System.out.println(e);
	}
	
	try {
	    FileWriter output = new FileWriter(args[1]);
	    BufferedWriter bufWrite = new BufferedWriter(output);
	    model.write(bufWrite);
	    bufWrite.flush();
	    System.out.println("data file: " + args[0] + " ==> " + args[1]);
	} catch(Exception e) {
	    System.out.println("Exception encountered when computing:");
	    System.out.println(e);
	}
    }
}
