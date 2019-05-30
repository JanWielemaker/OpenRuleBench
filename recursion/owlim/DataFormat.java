import java.io.*;
import com.hp.hpl.jena.rdf.model.*;
import com.hp.hpl.jena.rdf.model.Model;

public class DataFormat {
    public static void main (String args[]) {
	String NS = "http://test.org/";
	Model model = ModelFactory.createDefaultModel(); 
	Property par = model.createProperty(NS, "par");
	Property sib = model.createProperty(NS, "sib");
	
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
		if (line.compareTo("par") == 0) {
		    model.createResource(NS+first).addProperty(par, model.createResource(NS+second));
		} 
		else if (line.compareTo("sib") == 0) {
		    model.createResource(NS+first).addProperty(sib, model.createResource(NS+second));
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
