package drools;
import java.io.InputStreamReader;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

import org.drools.RuleBase;
import org.drools.RuleBaseFactory;
import org.drools.StatefulSession;
import org.drools.audit.WorkingMemoryFileLogger;
import org.drools.base.RuleNameEqualsAgendaFilter;
import org.drools.compiler.PackageBuilder;
import org.drools.compiler.PackageBuilderConfiguration;
import org.drools.spi.AgendaFilter;

public class WordNetInterface {
    public static void main(final String[] args) throws Exception {
	int test = Integer.parseInt(args[0]);
      String testS;
      switch(test){
          case 1: testS = "CoordinateTerms";break;
          case 2: testS = "testAllGlosses";break;
          case 3: testS = "testAllDirectHypernyms";break;
          case 4: testS = "testAllHypernyms";break;
          case 5: testS = "testAllDirectHyponyms";break;
          case 6: testS = "testAllHyponyms";break;
          case 7: testS = "testAllDirectMeronyms";break;
          case 8: testS = "testAllMeronyms";break;
          case 9: testS = "testAllDirectHolonyms";break;
          case 10: testS = "testAllHolonyms";break;
          case 11: testS = "testAllDirectTroponyms";break;
          case 12: testS = "testAllTroponyms";break;
          case 13: testS = "testAllDirectSimilars";break;
          case 14: testS = "testAllSimilars";break;
          case 15: testS = "testAllAntonyms";break;
          default: testS = "empty";
      }
    
      PackageBuilderConfiguration conf = new PackageBuilderConfiguration();
        final PackageBuilder builder = new PackageBuilder( conf );
        builder.addPackageFromDrl( new InputStreamReader( WordNetInterface.class.getResourceAsStream( "WordNetInterface_rules.drl" ) ) );
        final RuleBase ruleBase = RuleBaseFactory.newRuleBase();
        ruleBase.addPackage( builder.getPackage() );
        final StatefulSession session = ruleBase.newStatefulSession();
        final WorkingMemoryFileLogger logger = new WorkingMemoryFileLogger( session );
        logger.setFileName( "log/coordinateTerms" );
      
      // import WordNet data from the MySql database
      Connection conn = null;
        try{
            String userName = "xsb";
            String password = "xsb";
            String url = "jdbc:mysql://localhost/test";
            Class.forName ("com.mysql.jdbc.Driver").newInstance ();
            conn = DriverManager.getConnection (url, userName, password);
            //System.out.println ("Database connection established");
        }catch (Exception e){ System.err.println ("Cannot connect to database server: " + e.getMessage());} 
    
        Statement stat1 = conn.createStatement ();
        stat1.executeQuery ("SELECT Synset_id,W_num,Word,Ss_type,Sense_number,Tag_count FROM s");
        ResultSet rs1 = stat1.getResultSet ();
        S s;
        while (rs1.next ()){
          s = new S(rs1.getInt("Synset_id"),rs1.getInt("W_num"),rs1.getString("Word"),rs1.getInt("Ss_type"),rs1.getInt("Sense_number"),rs1.getInt("Tag_count"));
          session.insert( s );
        }
        rs1.close ();
        stat1.close ();
        
        switch(test){
          case 1: // CoordinateTerms
            break;
          case 2: // testAllGlosses
            Statement stat2 = conn.createStatement ();
              stat2.executeQuery ("SELECT synset_id,gloss FROM g");
              ResultSet rs2 = stat2.getResultSet ();
              G g;
              while (rs2.next ()){
                g = new G(rs2.getInt("synset_id"),rs2.getString("gloss"));
                session.insert( g );
              }
              rs2.close ();
              stat2.close ();
              break;
          case 3: // testAllHypernyms
          case 4: // testAllDirectHypernyms
          case 5: // testAllHyponyms
          case 6: // testAllDirectHyponyms
            Statement stat3 = conn.createStatement ();
              stat3.executeQuery ("SELECT synset_id1,synset_id2 FROM hyp");
              ResultSet rs3 = stat3.getResultSet ();
              Hyp hyp;
              while (rs3.next ()){
                hyp = new Hyp(rs3.getInt("synset_id1"),rs3.getInt("synset_id2"));
                session.insert( hyp );
              }
              rs3.close ();
              stat3.close ();
              break;
          case 7: // testAllMeronyms
          case 8: // testAllDirectMeronyms
          case 9: // testAllHolonyms
          case 10: // testAllDirectHolonyms
            Statement stat4 = conn.createStatement ();
              stat4.executeQuery ("SELECT synset_id1,synset_id2 FROM mm");
              ResultSet rs4 = stat4.getResultSet ();
              Mm mm;
              while (rs4.next ()){
                mm = new Mm(rs4.getInt("synset_id1"),rs4.getInt("synset_id2"));
                session.insert( mm );
              }
              rs4.close ();
              stat4.close ();
            break;
          case 11: // testAllTroponyms
          case 12: // testAllDirectTroponyms
            Statement stat5 = conn.createStatement ();
              stat5.executeQuery ("SELECT synset_id1,synset_id2 FROM ent");
              ResultSet rs5 = stat5.getResultSet ();
              Ent ent;
              while (rs5.next ()){
                ent = new Ent(rs5.getInt("synset_id1"),rs5.getInt("synset_id2"));
                session.insert( ent );
              }
              rs5.close ();
              stat5.close ();      
            break;
          case 13: // testAllSimilars
          case 14: // testAllDirectSimilars
            Statement stat6 = conn.createStatement ();
              stat6.executeQuery ("SELECT synset_id1,synset_id2 FROM sim");
              ResultSet rs6 = stat6.getResultSet ();
              Sim sim;
              while (rs6.next ()){
                sim = new Sim(rs6.getInt("synset_id1"),rs6.getInt("synset_id2"));
                session.insert( sim );
              }
              rs6.close ();
              stat6.close ();
            break;
          case 15: // testAllAntonyms
            Statement stat7 = conn.createStatement ();
              stat7.executeQuery ("SELECT synset_id1,w_num1,synset_id2,w_num2 FROM ant");
              ResultSet rs7 = stat7.getResultSet ();
              Ant ant;
              while (rs7.next ()){
                ant = new Ant(rs7.getInt("synset_id1"),rs7.getInt("w_num1"),rs7.getInt("synset_id2"),rs7.getInt("w_num2"));
                session.insert( ant );
              }
              rs7.close ();
              stat7.close ();
            break;
          default: //empty"
            System.out.println("not a valid test");
      }
        
        // close database
        if (conn != null){
            try{
                conn.close ();
                //System.out.println ("Database connection terminated");
            }
            catch (Exception e) { /* ignore close errors */ }
        }

        // query Drools
        long t1 = System.currentTimeMillis();
        AgendaFilter rnf = new RuleNameEqualsAgendaFilter(testS);
        session.fireAllRules(rnf);
        long t2 = System.currentTimeMillis();
        System.out.println("real: "+((t2 - t1) / 1000.0));
        logger.writeToDisk();
        session.dispose();
    }

    public static class S {
        private int synset_id;
        private int w_num;
        private String word;
        private int ss_type;
        private int sense_number;
        private int tag_count;
        
        public S() {}
        public S(int synset_id, int w_num, String word, int ss_type, int sense_number, int tag_count) {
            super();
            this.synset_id = synset_id;
            this.w_num = w_num;
            this.word = word;
            this.ss_type = ss_type;
            this.sense_number = sense_number;
            this.tag_count = tag_count;
        }
        public int getSynset_id() { return synset_id; }
        public int getW_num() { return w_num; }
        public String getWord() { return word; }
        public int getSs_type() { return ss_type; }
        public int getSense_number() { return sense_number; }
        public int getTag_count() { return tag_count; }        
    }

    public static class G {
        private int synset_id;
        private String gloss;
        public G() {}
        public G(int synset_id, String gloss) {
            super();
            this.synset_id = synset_id;
            this.gloss = gloss;
        }
        public int getSynset_id() { return synset_id; }
        public String getGloss() { return gloss; }
    }
    
    public static class Hyp {
        private int synset_id1;
        private int synset_id2;
        public Hyp() {}
        public Hyp(int synset_id1, int synset_id2) {
            super();
            this.synset_id1 = synset_id1;
            this.synset_id2 = synset_id2;
        }
        public int getSynset_id1() { return synset_id1; }
        public int getSynset_id2() { return synset_id2; }
    }

    public static class hypernymSynsets {
        private int synset_id1;
        private int synset_id2;
        public hypernymSynsets() {}
        public hypernymSynsets(int synset_id1, int synset_id2) {
            super();
            this.synset_id1 = synset_id1;
            this.synset_id2 = synset_id2;
        }
        public int getSynset_id1() { return synset_id1; }
        public int getSynset_id2() { return synset_id2; }
    }

    public static class hyponymSynsets {
        private int synset_id1;
        private int synset_id2;
        public hyponymSynsets() {}
        public hyponymSynsets(int synset_id1, int synset_id2) {
            super();
            this.synset_id1 = synset_id1;
            this.synset_id2 = synset_id2;
        }
        public int getSynset_id1() { return synset_id1; }
        public int getSynset_id2() { return synset_id2; }
    }
        
    public static class Mm {
        private int synset_id1;
        private int synset_id2;
        public Mm() {}
        public Mm(int synset_id1, int synset_id2) {
            super();
            this.synset_id1 = synset_id1;
            this.synset_id2 = synset_id2;
        }
        public int getSynset_id1() { return synset_id1; }
        public int getSynset_id2() { return synset_id2; }
    }

    public static class meronymSynsets {
        private int synset_id1;
        private int synset_id2;
        public meronymSynsets() {}
        public meronymSynsets(int synset_id1, int synset_id2) {
            super();
            this.synset_id1 = synset_id1;
            this.synset_id2 = synset_id2;
        }
        public int getSynset_id1() { return synset_id1; }
        public int getSynset_id2() { return synset_id2; }
    }
    
    public static class holonymSynsets {
        private int synset_id1;
        private int synset_id2;
        public holonymSynsets() {}
        public holonymSynsets(int synset_id1, int synset_id2) {
            super();
            this.synset_id1 = synset_id1;
            this.synset_id2 = synset_id2;
        }
        public int getSynset_id1() { return synset_id1; }
        public int getSynset_id2() { return synset_id2; }
    }
            
    public static class Ent {
        private int synset_id1;
        private int synset_id2;
        public Ent() {}
        public Ent(int synset_id1, int synset_id2) {
            super();
            this.synset_id1 = synset_id1;
            this.synset_id2 = synset_id2;
        }
        public int getSynset_id1() { return synset_id1; }
        public int getSynset_id2() { return synset_id2; }
    }
    
    public static class troponymSynsets {
        private int synset_id1;
        private int synset_id2;
        public troponymSynsets() {}
        public troponymSynsets(int synset_id1, int synset_id2) {
            super();
            this.synset_id1 = synset_id1;
            this.synset_id2 = synset_id2;
        }
        public int getSynset_id1() { return synset_id1; }
        public int getSynset_id2() { return synset_id2; }
    }
        
    public static class Sim {
        private int synset_id1;
        private int synset_id2;
        public Sim() {}
        public Sim(int synset_id1, int synset_id2) {
            super();
            this.synset_id1 = synset_id1;
            this.synset_id2 = synset_id2;
        }
        public int getSynset_id1() { return synset_id1; }
        public int getSynset_id2() { return synset_id2; }
    }

    public static class adjectiveClusterSynsets {
        private int synset_id1;
        private int synset_id2;
        public adjectiveClusterSynsets() {}
        public adjectiveClusterSynsets(int synset_id1, int synset_id2) {
            super();
            this.synset_id1 = synset_id1;
            this.synset_id2 = synset_id2;
        }
        public int getSynset_id1() { return synset_id1; }
        public int getSynset_id2() { return synset_id2; }
    }
        
    public static class Ant {
        private int synset_id1;
        private int w_num1;
        private int synset_id2;
        private int w_num2;
        public Ant() {}
        public Ant(int synset_id1, int w_num1, int synset_id2, int w_num2) {
            super();
            this.synset_id1 = synset_id1;
            this.w_num1 = w_num1;
            this.synset_id2 = synset_id2;
            this.w_num2 = w_num2;
        }
        public int getSynset_id1() { return synset_id1; }
        public int getW_num1() { return w_num1; }
        public int getSynset_id2() { return synset_id2; }
        public int getW_num2() { return w_num2; }
    }


    public static class Reach {
        private String source;
        private String target;
        public Reach() {}
        public Reach(String source, String target) {
            super();
            this.source = source;
            this.target = target;
        }
        
        public String getSource() {
            return source;
        }
        public void setSource(String source) {
            this.source = source;
        }
        
        public String getTarget() {
            return target;
        }
        public void setTarget(String target) {
            this.target = target;
        }
    }
}
