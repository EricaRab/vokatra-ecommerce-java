package product;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

public class Facts {

    String facts;
    int id;

    public Facts() {
    }

    public Facts(int id, String fact) {
        this.id = id;
        this.facts = fact;
    }

    public String get_facts() {
        return this.facts;
    }

    // toutes les anecdotes « Le saviez-vous ? »
    public Facts[] view_facts() throws Exception {
        Facts[] factsArray = new Facts[this.get_nb_facts()];
        String sql = "SELECT * FROM facts ORDER BY id_fact";

        Connect connect = new Connect();
        try (Connection conn = connect.connection();
             Statement statement = conn.createStatement();
             ResultSet result = statement.executeQuery(sql)) {
            int i = 0;
            while (result.next()) {
                int idFact = result.getInt("id_fact");
                String fact = result.getString("facts");
                factsArray[i] = new Facts(idFact, fact);
                i++;
            }
        }
        return factsArray;
    }

    public int get_nb_facts() throws Exception {
        int nbFact = 0;
        String sql = "SELECT count(id_fact) FROM facts";

        Connect connect = new Connect();
        try (Connection conn = connect.connection();
             Statement statement = conn.createStatement();
             ResultSet result = statement.executeQuery(sql)) {
            if (result.next()) {
                nbFact = result.getInt(1);
            }
        }
        return nbFact;
    }
}
