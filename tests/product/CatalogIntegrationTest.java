package product;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assumptions.assumeTrue;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Test;

/**
 * Tests d'intégration en lecture seule sur la base de démonstration.
 * Ignorés automatiquement si PostgreSQL n'est pas joignable.
 */
class CatalogIntegrationTest {

    private static boolean databaseAvailable;

    @BeforeAll
    static void checkDatabase() {
        try (Connection conn = new Connect().connection();
             PreparedStatement stmt = conn.prepareStatement("SELECT 1");
             ResultSet rs = stmt.executeQuery()) {
            databaseAvailable = rs.next();
        } catch (Exception e) {
            databaseAvailable = false;
        }
    }

    @Test
    void demoCatalogueContainsTheFourCategories() throws Exception {
        assumeTrue(databaseAvailable, "PostgreSQL indisponible");
        try (Connection conn = new Connect().connection();
             PreparedStatement stmt = conn.prepareStatement("SELECT count(*) FROM category");
             ResultSet rs = stmt.executeQuery()) {
            assertTrue(rs.next());
            assertEquals(4, rs.getInt(1));
        }
    }

    @Test
    void oilseedsCategoryHasFiveProductsWithFactSheets() throws Exception {
        assumeTrue(databaseAvailable, "PostgreSQL indisponible");
        Product[] oilseeds = new Product().get_product_per_cat(4);
        assertEquals(5, oilseeds.length);

        Product_info info = new Product_info().get_product_info_per_product(55);
        assertTrue(info.get_id_info() > 0);
        assertTrue(info.get_description().toLowerCase().contains("peanut"));
    }

    @Test
    void searchIsCaseInsensitiveAndPriceComesFromDatabase() throws Exception {
        assumeTrue(databaseAvailable, "PostgreSQL indisponible");
        Product[] results = new Product().search_product("banana");
        assertTrue(results.length >= 1);
        assertEquals("Banana", results[0].get_product_name());
        assertEquals(2600f, new Product().get_price(results[0].get_id_product()));
    }

    @Test
    void passwordStoredInPlaintextIsRejectedAgainstDemoAccount() throws Exception {
        assumeTrue(databaseAvailable, "PostgreSQL indisponible");
        assertFalse(new Users().connect_user("johndoe@gmail.com", "wrong-password"));
    }
}
