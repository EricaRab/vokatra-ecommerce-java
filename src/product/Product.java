package product;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class Product {

    int id_product;
    int id_category;
    String product_name;
    float price;
    String picture;
    int stock;

    // setters and getters
    public int get_id_product() {
        return this.id_product;
    }

    public int get_id_category() {
        return this.id_category;
    }

    public String get_product_name() {
        return this.product_name;
    }

    public float get_price() {
        return this.price;
    }

    public String get_picture() {
        return this.picture;
    }

    public int get_stock() {
        return this.stock;
    }

    public Product(int ip, int ic, String p_name, float prices, String pictures, int stockage) {
        this.id_product = ip;
        this.id_category = ic;
        this.product_name = p_name;
        this.price = prices;
        this.picture = pictures;
        this.stock = stockage;
    }

    public Product() {
    }

    // nombre de produits d'une catégorie
    public int get_number_of_product(int id_category) {
        int n = 0;
        String query = "SELECT count(id_product) FROM product WHERE id_category = ?";
        try {
            Connect connect = new Connect();
            try (Connection c = connect.connection();
                 PreparedStatement stmt = c.prepareStatement(query)) {
                stmt.setInt(1, id_category);
                try (ResultSet rs = stmt.executeQuery()) {
                    if (rs.next()) {
                        n = rs.getInt(1);
                    }
                }
            }
        } catch (Exception e) {
            // catalogue indisponible : on renvoie une liste vide
        }
        return n;
    }

    // produits d'une catégorie
    public Product[] get_product_per_cat(int id_category) throws Exception {
        int product_size = this.get_number_of_product(id_category);
        Product[] products = new Product[product_size];
        String query = "SELECT * FROM product "
            + "JOIN category ON product.id_category = category.id_category "
            + "WHERE product.id_category = ? ORDER BY product.product_name";

        Connect connect = new Connect();
        try (Connection c = connect.connection();
             PreparedStatement stmt = c.prepareStatement(query)) {
            stmt.setInt(1, id_category);
            try (ResultSet rs = stmt.executeQuery()) {
                int i = 0;
                while (rs.next()) {
                    int idProduct = rs.getInt(1);
                    int idCat = rs.getInt(2);
                    String name = rs.getString(3);
                    float price = rs.getFloat(4);
                    String picture = rs.getString(5);
                    int stock = rs.getInt(6);
                    products[i] = new Product(idProduct, idCat, name, price, picture, stock);
                    i++;
                }
            }
        }
        return products;
    }

    // nombre de résultats pour une recherche
    public int get_number_of_research(String name) throws Exception {
        int n = 0;
        String query = "SELECT count(id_product) FROM product WHERE product_name ILIKE ?";

        Connect connect = new Connect();
        try (Connection c = connect.connection();
             PreparedStatement stmt = c.prepareStatement(query)) {
            stmt.setString(1, "%" + name + "%");
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    n = rs.getInt(1);
                }
            }
        }
        return n;
    }

    // recherche d'un produit par son nom (insensible à la casse)
    public Product[] search_product(String name) throws Exception {
        String term = (name == null) ? "" : name.trim();
        if (term.isEmpty()) {
            return new Product[0];
        }

        int number = this.get_number_of_research(term);
        Product[] products = new Product[number];
        String query = "SELECT * FROM product WHERE product_name ILIKE ? ORDER BY product_name";

        Connect connect = new Connect();
        try (Connection c = connect.connection();
             PreparedStatement stmt = c.prepareStatement(query)) {
            stmt.setString(1, "%" + term + "%");
            try (ResultSet rs = stmt.executeQuery()) {
                int i = 0;
                while (rs.next()) {
                    int idProduct = rs.getInt(1);
                    int idCat = rs.getInt(2);
                    String productName = rs.getString(3);
                    float price = rs.getFloat(4);
                    String picture = rs.getString(5);
                    int stock = rs.getInt(6);
                    products[i] = new Product(idProduct, idCat, productName, price, picture, stock);
                    i++;
                }
            }
        }
        return products;
    }

    // true si le produit est encore en stock
    public boolean check_stock(int id_product) throws Exception {
        String query = "SELECT count(id_product) FROM product WHERE stock > 0 AND id_product = ?";

        Connect connect = new Connect();
        try (Connection c = connect.connection();
             PreparedStatement stmt = c.prepareStatement(query)) {
            stmt.setInt(1, id_product);
            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next() && rs.getInt(1) > 0;
            }
        }
    }

    // nom d'un produit
    public String get_name(int id_product) throws Exception {
        String query = "SELECT product_name FROM product WHERE id_product = ?";

        Connect connect = new Connect();
        try (Connection c = connect.connection();
             PreparedStatement stmt = c.prepareStatement(query)) {
            stmt.setInt(1, id_product);
            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next() ? rs.getString(1) : null;
            }
        }
    }

    // prix d'un produit
    public float get_price(int id_product) throws Exception {
        String query = "SELECT price FROM product WHERE id_product = ?";

        Connect connect = new Connect();
        try (Connection c = connect.connection();
             PreparedStatement stmt = c.prepareStatement(query)) {
            stmt.setInt(1, id_product);
            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next() ? rs.getFloat(1) : 0f;
            }
        }
    }

    // photo d'un produit
    public String get_pic(int id_product) throws Exception {
        String query = "SELECT picture FROM product WHERE id_product = ?";

        Connect connect = new Connect();
        try (Connection c = connect.connection();
             PreparedStatement stmt = c.prepareStatement(query)) {
            stmt.setInt(1, id_product);
            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next() ? rs.getString(1) : null;
            }
        }
    }
}
