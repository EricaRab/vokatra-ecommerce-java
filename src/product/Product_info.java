package product;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class Product_info {

    int id_info;
    int id_product;
    String description;
    float calories;
    float cholesterol;
    float protein;

    public Product_info() {
    }

    public int get_id_info() {
        return this.id_info;
    }

    public int get_id_product() {
        return this.id_product;
    }

    public String get_description() {
        return this.description;
    }

    public float get_calories() {
        return this.calories;
    }

    public float get_cholesterol() {
        return this.cholesterol;
    }

    public float get_protein() {
        return this.protein;
    }

    public Product_info(int id, int idp, String desc, float cal, float chol, float prot) {
        this.id_info = id;
        this.id_product = idp;
        this.description = desc;
        this.calories = cal;
        this.cholesterol = chol;
        this.protein = prot;
    }

    public Product_info get_product_info_per_product(int id_product) {
        Product_info prodinf = new Product_info();
        String query = "SELECT product_info.* FROM product_info "
            + "JOIN product ON product_info.id_product = product.id_product "
            + "WHERE product_info.id_product = ?";

        try {
            Connect connect = new Connect();
            try (Connection c = connect.connection();
                 PreparedStatement stmt = c.prepareStatement(query)) {
                stmt.setInt(1, id_product);
                try (ResultSet rs = stmt.executeQuery()) {
                    if (rs.next()) {
                        int idInfo = rs.getInt("id_info");
                        int idp = rs.getInt("id_product");
                        String desc = rs.getString("description");
                        float cal = rs.getFloat("calories");
                        float chol = rs.getFloat("cholesterol");
                        float prot = rs.getFloat("protein");
                        prodinf = new Product_info(idInfo, idp, desc, cal, chol, prot);
                    }
                }
            }
        } catch (Exception e) {
            // pas d'informations : on renvoie un objet vide
        }
        return prodinf;
    }
}
