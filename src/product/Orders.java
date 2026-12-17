package product;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

/**
 * Lecture de l'historique des commandes validées (state = 1) d'un client.
 */
public class Orders {

    public OrderLine[] get_orders(int idClient) throws Exception {
        String countSql = "SELECT count(*) FROM kart WHERE state = 1 AND id_user = ?";
        String listSql =
            "SELECT k.id_kart, k.product_id, p.product_name, k.quantity, k.product_price, "
            + "k.total_price, k.order_date, k.delivery_address, k.delivery_date, "
            + "k.payment_method, k.payment_reference, k.payment_status "
            + "FROM kart k JOIN product p ON p.id_product = k.product_id "
            + "WHERE k.id_user = ? AND k.state = 1 "
            + "ORDER BY k.order_date DESC, k.id_kart DESC";

        Connect connect = new Connect();
        try (Connection conn = connect.connection()) {
            int size;
            try (PreparedStatement count = conn.prepareStatement(countSql)) {
                count.setInt(1, idClient);
                try (ResultSet rs = count.executeQuery()) {
                    rs.next();
                    size = rs.getInt(1);
                }
            }

            OrderLine[] lines = new OrderLine[size];
            int i = 0;
            try (PreparedStatement stmt = conn.prepareStatement(listSql)) {
                stmt.setInt(1, idClient);
                try (ResultSet rs = stmt.executeQuery()) {
                    while (rs.next()) {
                        Date orderDate = rs.getDate("order_date");
                        Date deliveryDate = rs.getDate("delivery_date");
                        lines[i++] = new OrderLine(
                            rs.getInt("id_kart"),
                            rs.getInt("product_id"),
                            rs.getString("product_name"),
                            rs.getInt("quantity"),
                            rs.getFloat("product_price"),
                            rs.getFloat("total_price"),
                            orderDate == null ? "" : orderDate.toString(),
                            rs.getString("delivery_address"),
                            deliveryDate == null ? "" : deliveryDate.toString(),
                            rs.getString("payment_method"),
                            rs.getString("payment_reference"),
                            rs.getString("payment_status")
                        );
                    }
                }
            }
            return lines;
        }
    }

    /**
     * Lignes d'une commande précise identifiée par sa référence.
     */
    public OrderLine[] get_order(int idClient, String reference) throws Exception {
        if (reference == null || reference.trim().isEmpty()) {
            return new OrderLine[0];
        }
        String sql =
            "SELECT k.id_kart, k.product_id, p.product_name, k.quantity, k.product_price, "
            + "k.total_price, k.order_date, k.delivery_address, k.delivery_date, "
            + "k.payment_method, k.payment_reference, k.payment_status "
            + "FROM kart k JOIN product p ON p.id_product = k.product_id "
            + "WHERE k.id_user = ? AND k.state = 1 AND k.payment_reference = ? "
            + "ORDER BY k.id_kart";

        List<OrderLine> lines = new ArrayList<>();
        Connect connect = new Connect();
        try (Connection conn = connect.connection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, idClient);
            stmt.setString(2, reference.trim());
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Date orderDate = rs.getDate("order_date");
                    Date deliveryDate = rs.getDate("delivery_date");
                    lines.add(new OrderLine(
                        rs.getInt("id_kart"),
                        rs.getInt("product_id"),
                        rs.getString("product_name"),
                        rs.getInt("quantity"),
                        rs.getFloat("product_price"),
                        rs.getFloat("total_price"),
                        orderDate == null ? "" : orderDate.toString(),
                        rs.getString("delivery_address"),
                        deliveryDate == null ? "" : deliveryDate.toString(),
                        rs.getString("payment_method"),
                        rs.getString("payment_reference"),
                        rs.getString("payment_status")
                    ));
                }
            }
        }
        return lines.toArray(new OrderLine[0]);
    }
}
