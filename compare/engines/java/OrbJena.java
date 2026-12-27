import java.io.*;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;

import org.apache.jena.graph.*;
import org.apache.jena.graph.GraphMemFactory;
import org.apache.jena.reasoner.rulesys.*;
import org.apache.jena.reasoner.InfGraph;
import org.apache.jena.util.iterator.ExtendedIterator;

/** Run a program written by convert.pl on the rule engine of Jena.

    Reads prog.rules, query.txt and the facts from the current directory.
    See java.pl for the way relations are represented as triples.
*/
public class OrbJena {
    static final Node TRUE = NodeFactory.createURI("true");

    static String[] split(String line) {
        return line.split("\t", -1);
    }

    static Node uri(String s) {
        return NodeFactory.createURI(s);
    }

    static void load(Graph g, Path file) throws IOException {
        String base = file.getFileName().toString();
        int dot = base.lastIndexOf('.');
        String name = base.substring(0, dot), layout = base.substring(dot+1);
        Node pred = uri("p:" + name);
        Node[] column = new Node[20];
        for (int i = 0; i < column.length; i++)
            column[i] = uri("p:" + name + (i+1));
        // Share the nodes: each constant is created once
        HashMap<String,Node> nodes = new HashMap<>();

        try (BufferedReader in = Files.newBufferedReader(file)) {
            for (String line; (line = in.readLine()) != null; ) {
                String[] f = split(line);
                Node[] n = new Node[f.length];
                for (int i = 0; i < f.length; i++)
                    n[i] = nodes.computeIfAbsent(f[i], OrbJena::uri);
                switch (layout) {
                    case "unary":  g.add(Triple.create(n[0], pred, TRUE)); break;
                    case "binary": g.add(Triple.create(n[0], pred, n[1])); break;
                    case "triple": g.add(Triple.create(n[0], n[1], n[2])); break;
                    case "node":
                        Node b = NodeFactory.createBlankNode();
                        for (int i = 0; i < n.length; i++)
                            g.add(Triple.create(b, column[i], n[i]));
                        break;
                    default: throw new IOException("Unknown layout " + layout);
                }
            }
        }
    }

    static String text(Node n) {
        String s = n.getURI();
        return s.indexOf('%') < 0 ? s
             : URLDecoder.decode(s, StandardCharsets.UTF_8);
    }

    public static void main(String[] argv) throws Exception {
        boolean check = Arrays.asList(argv).contains("check");
        long t0 = System.nanoTime();
        Graph data = GraphMemFactory.createDefaultGraph();
        List<Path> files = new ArrayList<>();
        try (DirectoryStream<Path> ds = Files.newDirectoryStream(
                 Path.of("."), "*.{unary,binary,triple,node}")) {
            for (Path p : ds) files.add(p);
        }
        for (Path p : files) load(data, p);

        List<Rule> rules = Rule.parseRules(Files.readString(Path.of("prog.rules")));
        GenericRuleReasoner reasoner = new GenericRuleReasoner(rules);
        // Do not hide args(...) terms from the results
        reasoner.setFunctorFiltering(false);
        InfGraph inf = reasoner.bind(data);
        long t1 = System.nanoTime();

        List<String> query = Files.readAllLines(Path.of("query.txt"));
        String layout = query.get(0), name = query.get(1);
        List<String> args = query.subList(2, query.size());
        Node s = arg(args.get(0));
        Node o = layout.equals("binary") ? arg(args.get(1)) : Node.ANY;
        if (layout.equals("functor"))
            for (String a : args.subList(1, args.size()))
                if (!a.equals("_"))
                    throw new IllegalArgumentException("bound argument");

        long count = 0;
        PrintWriter out = check ? new PrintWriter("orb_answers.txt", "UTF-8")
                                : null;
        ExtendedIterator<Triple> it = inf.find(s, uri("p:" + name), o);
        while (it.hasNext()) {
            Triple t = it.next();
            count++;
            if (out == null) continue;
            out.print(name + "(" + text(t.getSubject()));
            if (layout.equals("binary"))
                out.print("," + text(t.getObject()));
            else if (layout.equals("functor"))
                for (Node n : ((Functor)t.getObject().getLiteralValue())
                                  .getArgs())
                    out.print("," + text(n));
            out.println(")");
        }
        if (out != null) out.close();
        long t2 = System.nanoTime();
        System.out.printf(Locale.ROOT, "answers %d load %.0f ms query %.0f ms%n",
                          count, (t1-t0)/1e6, (t2-t1)/1e6);
        Files.writeString(Path.of("orb_done.txt"), "done\n");
    }

    static Node arg(String a) {
        return a.equals("_") ? Node.ANY : uri(a.substring(1));
    }
}
