package product;

import java.security.SecureRandom;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.LinkedHashMap;
import java.util.Map;

public class Kart {

    private static final SecureRandom RANDOM = new SecureRandom();
    private static final String[] PAYMENT_METHODS = {"Orange Money", "MVola"};

    int id_kart;
    int id_product;
    float price;
    int quantity;
    int id_client;
    float total_price;

    public int get_id_kart() {
        return this.id_kart;
    }

    public int get_id_product() {
        return this.id_product;
    }

    public float get_price() {
        return this.price;
    }

    public int get_quantity() {
        return this.quantity;
    }

    public int get_id_client() {
        return this.id_client;
    }

    public float get_total_price() {
        return this.total_price;
    }

    public Kart(int k_id, int id_product, float price, int quantity, int id_client, float tprc) {
        this.id_kart = k_id;
        this.id_product = id_product;
        this.price = price;
        this.quantity = quantity;
        this.id_client = id_client;
        this.total_price = tprc;
    }

    public Kart() {
    }

    /**
     * Ajoute une ligne au panier. state = 0 : panier en cours.
     * Le prix unitaire est relu depuis la table {@code product} : il n'est jamais
     * accepté depuis le navigateur. La quantité est bornée à 20 et le stock
     * disponible est contrôlé dès l'ajout.
     *
     * @return true si une ligne a été ajoutée, false si le produit est inconnu
     *         ou en stock insuffisant
     */
    public boolean add_kart(int id_product, int quantity, int id_client) throws Exception {
        if (quantity < 1 || quantity > 20) {
            return false;
        }
        String query = "INSERT INTO kart "
            + "(product_id, quantity, product_price, id_user, total_price, order_date, state) "
            + "SELECT id_product, ?, price, ?, price * ?, CURRENT_DATE, 0 FROM product "
            + "WHERE id_product = ? AND stock >= ?";

        Connect connect = new Connect();
        try (Connection conn = connect.connection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, quantity);
            stmt.setInt(2, id_client);
            stmt.setInt(3, quantity);
            stmt.setInt(4, id_product);
            stmt.setInt(5, quantity);
            return stmt.executeUpdate() == 1;
        }
    }

    // total du panier en cours
    public float sum_price(int user_id) throws Exception {
        float montant = 0;
        String query = "SELECT COALESCE(SUM(total_price), 0) FROM kart "
            + "WHERE state = 0 AND id_user = ?";

        Connect connect = new Connect();
        try (Connection conn = connect.connection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, user_id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    montant = rs.getFloat(1);
                }
            }
        }
        return montant;
    }

    /**
     * Valide la commande dans une transaction :
     * <ol>
     *   <li>verrouille les lignes du panier et les produits concernés ;</li>
     *   <li>vérifie le stock cumulé par produit ;</li>
     *   <li>décrémente le stock ;</li>
     *   <li>passe les lignes du panier à state = 1 et enregistre livraison / paiement simulé.</li>
     * </ol>
     * En cas de stock insuffisant ou d'erreur, la transaction est annulée et le
     * panier reste intact.
     */
    public OrderResult validate_order(int user_id, String deliveryAddress,
                                      String deliveryDate, String paymentMethod) throws Exception {
        String address = deliveryAddress == null ? "" : deliveryAddress.trim();
        if (address.isEmpty() || address.length() > 255) {
            return new OrderResult(false, null, "A delivery address is required.");
        }
        if (paymentMethod == null || !isPaymentMethod(paymentMethod)) {
            return new OrderResult(false, null, "Choose a mobile payment method.");
        }
        LocalDate date;
        try {
            date = LocalDate.parse(deliveryDate == null ? "" : deliveryDate.trim());
        } catch (Exception e) {
            return new OrderResult(false, null, "Choose a valid delivery date.");
        }
        if (date.isBefore(LocalDate.now())) {
            return new OrderResult(false, null, "The delivery date cannot be in the past.");
        }

        String reference = generateReference();
        String lockQuery =
            "SELECT k.product_id, k.quantity, p.product_name, p.stock "
            + "FROM kart k JOIN product p ON p.id_product = k.product_id "
            + "WHERE k.id_user = ? AND k.state = 0 ORDER BY k.id_kart FOR UPDATE";
        String stockQuery = "UPDATE product SET stock = stock - ? WHERE id_product = ?";
        String validateQuery =
            "UPDATE kart SET state = 1, order_date = CURRENT_DATE, delivery_address = ?, "
            + "delivery_date = ?, payment_method = ?, payment_reference = ?, "
            + "payment_status = 'simulated' WHERE id_user = ? AND state = 0";

        Connect connect = new Connect();
        try (Connection conn = connect.connection()) {
            conn.setAutoCommit(false);
            try {
                Map<Integer, Integer> needed = new LinkedHashMap<>();
                Map<Integer, String> names = new LinkedHashMap<>();

                try (PreparedStatement lock = conn.prepareStatement(lockQuery)) {
                    lock.setInt(1, user_id);
                    try (ResultSet rs = lock.executeQuery()) {
                        while (rs.next()) {
                            int productId = rs.getInt("product_id");
                            int qty = rs.getInt("quantity");
                            int stock = rs.getInt("stock");
                            String name = rs.getString("product_name");
                            int total = needed.getOrDefault(productId, 0) + qty;
                            if (stock < total) {
                                conn.rollback();
                                return new OrderResult(false, null,
                                    "Not enough stock for " + name + " (available: " + stock + ").");
                            }
                            needed.put(productId, total);
                            names.put(productId, name);
                        }
                    }
                }

                if (needed.isEmpty()) {
                    conn.rollback();
                    return new OrderResult(false, null, "Your cart is empty.");
                }

                try (PreparedStatement updateStock = conn.prepareStatement(stockQuery)) {
                    for (Map.Entry<Integer, Integer> entry : needed.entrySet()) {
                        updateStock.setInt(1, entry.getValue());
                        updateStock.setInt(2, entry.getKey());
                        updateStock.addBatch();
                    }
                    updateStock.executeBatch();
                }

                try (PreparedStatement validate = conn.prepareStatement(validateQuery)) {
                    validate.setString(1, address);
                    validate.setDate(2, Date.valueOf(date));
                    validate.setString(3, paymentMethod);
                    validate.setString(4, reference);
                    validate.setInt(5, user_id);
                    validate.executeUpdate();
                }

                conn.commit();
                return new OrderResult(true, reference, "Order confirmed.");
            } catch (Exception e) {
                conn.rollback();
                throw e;
            } finally {
                conn.setAutoCommit(true);
            }
        }
    }

    private static boolean isPaymentMethod(String method) {
        for (String allowed : PAYMENT_METHODS) {
            if (allowed.equals(method)) {
                return true;
            }
        }
        return false;
    }

    private static String generateReference() {
        String datePart = LocalDate.now().format(DateTimeFormatter.BASIC_ISO_DATE);
        String randomPart = String.format("%06X", RANDOM.nextInt(0x1000000));
        return "VOK-" + datePart + "-" + randomPart;
    }

    // nombre de lignes dans le panier en cours
    public int count_kart(int id_client) throws Exception {
        int n = 0;
        String query = "SELECT count(id_kart) FROM kart WHERE state = 0 AND id_user = ?";

        Connect connect = new Connect();
        try (Connection conn = connect.connection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, id_client);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    n = rs.getInt(1);
                }
            }
        }
        return n;
    }

    // lignes du panier en cours
    public Kart[] get_kart(int id_client) throws Exception {
        int size = this.count_kart(id_client);
        Kart[] karts = new Kart[size];
        String query = "SELECT * FROM kart WHERE state = 0 AND id_user = ? ORDER BY id_kart";

        Connect connect = new Connect();
        try (Connection conn = connect.connection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, id_client);
            try (ResultSet rs = stmt.executeQuery()) {
                int i = 0;
                while (rs.next()) {
                    int kId = rs.getInt("id_kart");
                    int pId = rs.getInt("product_id");
                    int qtt = rs.getInt("quantity");
                    float pPrice = rs.getFloat("product_price");
                    int uId = rs.getInt("id_user");
                    float tP = rs.getFloat("total_price");
                    karts[i] = new Kart(kId, pId, pPrice, qtt, uId, tP);
                    i++;
                }
            }
        }
        return karts;
    }

    // vide le panier en cours (les commandes validées sont conservées)
    public void delete_kart(int id_client) throws Exception {
        String query = "DELETE FROM kart WHERE id_user = ? AND state = 0";

        Connect connect = new Connect();
        try (Connection conn = connect.connection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, id_client);
            stmt.executeUpdate();
        }
    }

    // supprime une ligne du panier en cours uniquement (jamais une commande validée)
    public void delete_kart_line(int id_kart, int id_client) throws Exception {
        String query = "DELETE FROM kart WHERE id_user = ? AND id_kart = ? AND state = 0";

        Connect connect = new Connect();
        try (Connection conn = connect.connection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, id_client);
            stmt.setInt(2, id_kart);
            stmt.executeUpdate();
        }
    }

    // nombre de commandes validées
    public int count_kart_validated(int id_client) throws Exception {
        int n = 0;
        String query = "SELECT count(id_kart) FROM kart WHERE state = 1 AND id_user = ?";

        Connect connect = new Connect();
        try (Connection conn = connect.connection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, id_client);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    n = rs.getInt(1);
                }
            }
        }
        return n;
    }

    // commandes validées d'un utilisateur (usage administrateur)
    public Kart[] get_orders_to_deliver(int id_client) throws Exception {
        int size = this.count_kart_validated(id_client);
        Kart[] karts = new Kart[size];
        String query = "SELECT * FROM kart WHERE state = 1 AND id_user = ? ORDER BY order_date, id_kart";

        Connect connect = new Connect();
        try (Connection conn = connect.connection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, id_client);
            try (ResultSet rs = stmt.executeQuery()) {
                int i = 0;
                while (rs.next()) {
                    int kId = rs.getInt("id_kart");
                    int pId = rs.getInt("product_id");
                    int qtt = rs.getInt("quantity");
                    float pPrice = rs.getFloat("product_price");
                    int uId = rs.getInt("id_user");
                    float tP = rs.getFloat("total_price");
                    karts[i] = new Kart(kId, pId, pPrice, qtt, uId, tP);
                    i++;
                }
            }
        }
        return karts;
    }
}
