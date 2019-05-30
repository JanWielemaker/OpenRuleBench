//package com.ontoprise.tools.benchmark.openrule;

import java.io.File;
import java.lang.management.ManagementFactory;
import java.util.ArrayList;
import java.util.List;
import java.util.Properties;

import org.semanticweb.kaon2.api.Axiom;
import org.semanticweb.kaon2.api.KAON2Exception;
import org.semanticweb.kaon2.api.KAON2Factory;
import org.semanticweb.kaon2.api.KAON2Manager;
import org.semanticweb.kaon2.api.Ontology;
import org.semanticweb.kaon2.api.OntologyManager;
import org.semanticweb.kaon2.api.logic.PredicateSymbol;
import org.semanticweb.kaon2.api.logic.Term;
import org.semanticweb.kaon2.api.reasoner.Query;
import org.semanticweb.kaon2.api.reasoner.Reasoner;

import com.ontoprise.api.loader.DirectInsert;
import com.ontoprise.config.IConfig;

// 2010-03-19, ontoprise.de: josp, dara : Updated version for OntoBroker 6.0.0
public class MainMemoryUpdate {
    private static final String ONTO_CONFIG = "OntoConfig.prp";
    private static final boolean INSERT_INTERNAL = true;

    public static void main(String... args) throws KAON2Exception, InterruptedException {
        long totalMemory = ManagementFactory.getMemoryMXBean().getHeapMemoryUsage().getMax() / (1024 * 1024);
        System.out.println("# MainMemoryUpdate: " + com.ontoprise.config.EConfig.getFullVersion());
        System.out.println("# OntoConfig      : " + new File(ONTO_CONFIG).getAbsolutePath());
        System.out.println("# totalMemory     : " + totalMemory  + " MByte");
        if (args.length != 2) {
            logUsageAndExit();
        }
        String specArg = args[0].toLowerCase();
        String patternArg = args[1].toLowerCase();
        int size = -1;
        if (specArg.equals("50k")) {
            size = 50000;
        } else if (specArg.equals("100k")) {
            size = 100000;
        } else if (specArg.equals("250k")) {
            size = 250000;
        } else if (specArg.equals("500k")) {
            size = 500000;
        } else if (specArg.equals("1m")) {
            size = 1000000;
        } else {
            System.out.println("Unknown <spec> parameter: " + specArg);
            logUsageAndExit();
        }
        Pattern pattern = null;
        if (patternArg.equals("p1i")) {
            pattern = Pattern.P_1_i;
        } else if (patternArg.equals("pi1")) {
            pattern = Pattern.P_i_1;
        } else if (patternArg.equals("pii")) {
            pattern = Pattern.P_i_i;
        } else {
            System.out.println("Unknown <pattern> parameter: " + patternArg);
            logUsageAndExit();
        }
        testPattern(size, pattern);
    }

    public enum Pattern {
        P_1_i("p(1, i)"),
        P_i_1("p(i, 1)"),
        P_i_i("p(i, i)");
        private final String _patternString;

        private Pattern(String pattern) {
            _patternString = pattern;
        }

        @Override
        public String toString() {
            return _patternString;
        }
    }

    public static void testPattern(int size, Pattern pattern) throws KAON2Exception, InterruptedException {
        String patternString = "";
        switch (pattern) {
			case P_1_i:	patternString = "(1,i)"; break;
			case P_i_1:	patternString = "(i,1)"; break;
			case P_i_i:	patternString = "(i,i)"; break;
        }
        System.out.println("../data/upper" + size + "_pattern" + patternString + "_ontoBroker.ontoBroker");
        Properties properties = new Properties();
        properties.put(IConfig.PATH_TO_CONFIG_FILE, ONTO_CONFIG);
        OntologyManager manager = KAON2Manager.newOntologyManager(properties);
        KAON2Factory f = KAON2Manager.factory();
        Ontology ontology = manager.createOntology("module:m1", null);
        PredicateSymbol p = KAON2Manager.factory().predicateSymbol("p", 2);
        Term one = f.constant(1);
        Term m1 = ontology.getModule();
        long timeStart = 0;
        long timeStop = 0;
        if (INSERT_INTERNAL) {
            // Fast insert (using the internal API)
            List<Axiom> factList = createPatternList(size, pattern, f, p, one, m1);
            DirectInsert store = new DirectInsert(ontology);
            
            // explicit GC
            System.gc();
            
            timeStart = System.currentTimeMillis();
            store.add(factList);
            timeStop = System.currentTimeMillis();
            
            System.out.println("inserting cputime: " + seconds(timeStop - timeStart));
            System.out.println("inserting walltime: " + seconds(timeStop - timeStart));
        } else {
            // Slow insert (via the public API)
            List<Axiom> factList = createPatternList(size, pattern, f, p, one, m1);
            
            System.gc();
            
            // Insert
            timeStart = System.currentTimeMillis();
            ontology.addAxioms(factList);
            timeStop = System.currentTimeMillis();
            System.out.println("inserting cputime: " + seconds(timeStop - timeStart));
            System.out.println("inserting walltime: " + seconds(timeStop - timeStart));
        }

        // Select via query (with inferencing turned off). If you omit the "skipSendingAnswers" flag then
        // the result is copied from the EDB to an intermediate result buffer.
        Reasoner reasoner = ontology.createReasoner();
        // Query query = reasoner.createQuery(null, "<- p(1,1). inferOff;skipSendingAnswers");
        // for(int i=0;i<=size;i++){
        // switch (pattern) {
        // case P_1_i:
        // query = reasoner.createQuery(null, "<- p(1,"+i+"). inferOff;skipSendingAnswers");
        // break;
        // case P_i_1:
        // query = reasoner.createQuery(null, "<- p("+i+",1). inferOff;skipSendingAnswers");
        // break;
        // case P_i_i:
        // query = reasoner.createQuery(null, "<- p("+i+","+i+"). inferOff;skipSendingAnswers");
        // break;
        // }
        // query.open();
        // while (!query.afterLast()) {
        // query.next();
        // }
        // System.out.println(i);
        // query.close();
        // query.dispose();
        // }
        Query query = reasoner.createQuery(null, "@{options[inferOff,skipSendingAnswers]} ?- p(?X,?Y).");
        // do not measure prepare time!
        timeStart = System.currentTimeMillis();
        query.open();
        while (!query.afterLast()) {
            query.next();
        }
        query.close();
        timeStop = System.currentTimeMillis();
        reasoner.dispose();
        System.out.println("selecting cputime: " + seconds(timeStop - timeStart));
        System.out.println("selecting walltime: " + seconds(timeStop - timeStart));

        // Delete all inserted facts
        // long deleteStart = System.currentTimeMillis();
        // ontology.removeAllAxioms();
        // long deleteStop = System.currentTimeMillis();
        // System.out.println("Time for deleting " + size + " facts: " + (deleteStop-deleteStart) + " ms.");
        List<Axiom> factList = new ArrayList<Axiom>(size);
        // Prepare delete (create the objects to be deleted)
        switch (pattern) {
            case P_1_i:
                for (int i = 0; i < size; i++) {
                    factList.add(f.literal(m1, true, p, new Term[] {one, f.constant(i)}));
                }
                break;
            case P_i_1:
                for (int i = 0; i < size; i++) {
                    factList.add(f.literal(m1, true, p, new Term[] {f.constant(i), one}));
                }
                break;
            case P_i_i:
                for (int i = 0; i < size; i++) {
                    Term iTerm = f.constant(i);
                    factList.add(f.literal(m1, true, p, new Term[] {iTerm, iTerm}));
                }
                break;
        }
        // Delete
        timeStart = System.currentTimeMillis();
        ontology.removeAxioms(factList);
        timeStop = System.currentTimeMillis();
        System.out.println("deleting cputime: " + seconds(timeStop - timeStart));
        System.out.println("deleting walltime: " + seconds(timeStop - timeStart));
    }

    private static List<Axiom> createPatternList(int size, Pattern pattern, KAON2Factory f, PredicateSymbol p, Term one, Term m1) {
        List<Axiom> factList = new ArrayList<Axiom>(size);
        // Prepare insert (create the objects to be inserted)
        switch (pattern) {
            case P_1_i:
                for (int i = 0; i < size; i++) {
                    factList.add(f.literal(m1, true, p, new Term[] {one, f.constant(i)}));
                }
                break;
            case P_i_1:
                for (int i = 0; i < size; i++) {
                    factList.add(f.literal(m1, true, p, new Term[] {f.constant(i), one}));
                }
                break;
            case P_i_i:
                for (int i = 0; i < size; i++) {
                    Term iTerm = f.constant(i);
                    factList.add(f.literal(m1, true, p, new Term[] {iTerm, iTerm}));
                }
                break;
        }
        return factList;
    }

    private static double seconds(long millis) {
        return millis / 1000.0;
    }

    private static void logUsageAndExit() {
        System.out.println("Usage: MainMemoryUpdate <spec> <pattern> where <spec> is 50k, 100k, 250k, 500k, 1m and <pattern> is p1i, pi1, pii");
        System.exit(1);
    }
}
