package product;

import java.sql.Connection;
import java.sql.DriverManager;

/**
 * Ouvre une connexion JDBC vers la base PostgreSQL de Vokatra.
 *
 * Les paramètres peuvent être surchargés par des variables d'environnement :
 * <ul>
 *   <li>{@code VOKATRA_DB_URL} (défaut : jdbc:postgresql://localhost:5432/vokatra)</li>
 *   <li>{@code VOKATRA_DB_USER} (défaut : postgres)</li>
 *   <li>{@code VOKATRA_DB_PASSWORD} (défaut : root)</li>
 * </ul>
 */
public class Connect {

    private static final String DEFAULT_URL = "jdbc:postgresql://localhost:5432/vokatra";
    private static final String DEFAULT_USER = "postgres";
    private static final String DEFAULT_PASSWORD = "root";

    Connection connection = null;

    private static String env(String name, String defaultValue) {
        String value = System.getenv(name);
        if (value == null || value.trim().isEmpty()) {
            value = System.getProperty(name);
        }
        return (value == null || value.trim().isEmpty()) ? defaultValue : value.trim();
    }

    public Connection connection() throws Exception {
        String url = env("VOKATRA_DB_URL", DEFAULT_URL);
        String user = env("VOKATRA_DB_USER", DEFAULT_USER);
        String password = env("VOKATRA_DB_PASSWORD", DEFAULT_PASSWORD);

        try {
            Class.forName("org.postgresql.Driver");
            connection = DriverManager.getConnection(url, user, password);
            return connection;
        } catch (Exception e) {
            throw new Exception(
                "Connexion PostgreSQL impossible (" + url + ", utilisateur " + user + ")", e
            );
        }
    }
}
