<%@page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.*,product.*"%>
<%
    Object uid = session.getAttribute("user_id");
    if (uid == null) {
        response.sendRedirect("index.jsp?etat=2");
        return;
    }
    int idClient = (Integer) uid;
    OrderLine[] allLines = new Orders().get_orders(idClient);
    Map<String, List<OrderLine>> orders = new LinkedHashMap<>();
    for (OrderLine line : allLines) {
        String ref = line.getPaymentReference() == null ? "" : line.getPaymentReference();
        orders.computeIfAbsent(ref, k -> new ArrayList<>()).add(line);
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="order.css">
    <title>My orders</title>
    <link rel="stylesheet" type="text/css" href="responsive.css" media="screen" />
    <script src="responsive.js"></script>
</head>
<body>
<div class="container">
    <div class="navBar">
        <a href="index.jsp"><img src="pictures/logo_vokatra.png" alt="logo" id="logo"></a>
        <a href="verification_connection.jsp"><img src="pictures/profile.png" alt="profile" id="prof"></a>
        <a href="view_kart_traitement.jsp"><img src="pictures/kart.png" alt="cart" id="kart"></a>
        <a href="menu.jsp"><img src="pictures/burger.png" alt="menu" id="burg"></a>
    </div>

    <div class="order-page">
        <p class="eyebrow">History</p>
        <h1>My orders</h1>

        <% if (orders.isEmpty()) { %>
            <p class="empty-orders">You have not placed any order yet.</p>
        <% } else { %>
            <% for (Map.Entry<String, List<OrderLine>> entry : orders.entrySet()) {
                   List<OrderLine> lines = entry.getValue();
                   OrderLine first = lines.get(0);
                   float total = 0f;
                   for (OrderLine line : lines) { total += line.getTotalPrice(); }
            %>
            <div class="order-card">
                <div class="order-card-head">
                    <div>
                        <span>Reference</span>
                        <strong><%= Html.escape(entry.getKey()) %></strong>
                    </div>
                    <div>
                        <span>Order date</span>
                        <strong><%= Html.escape(first.getOrderDate()) %></strong>
                    </div>
                    <div>
                        <span>Payment</span>
                        <strong><%= Html.escape(first.getPaymentMethod()) %> (simulated)</strong>
                    </div>
                </div>
                <p class="order-delivery">Delivery to <strong><%= Html.escape(first.getDeliveryAddress()) %></strong> on <strong><%= Html.escape(first.getDeliveryDate()) %></strong></p>
                <table class="order-table">
                    <thead>
                        <tr><th>Product</th><th>Qty</th><th>Unit price</th><th>Total</th></tr>
                    </thead>
                    <tbody>
                    <% for (OrderLine line : lines) { %>
                        <tr>
                            <td><%= Html.escape(line.getProductName()) %></td>
                            <td><%= line.getQuantity() %></td>
                            <td><%= Html.price(line.getProductPrice()) %> MGA</td>
                            <td><%= Html.price(line.getTotalPrice()) %> MGA</td>
                        </tr>
                    <% } %>
                    </tbody>
                    <tfoot>
                        <tr><td colspan="3">Order total</td><td><%= Html.price(total) %> MGA</td></tr>
                    </tfoot>
                </table>
            </div>
            <% } %>
        <% } %>

        <div class="order-actions">
            <a class="primary-link" href="viewKart.jsp">Back to cart</a>
            <a class="secondary-link" href="index.jsp">Continue shopping</a>
        </div>
    </div>
</div>
</body>
</html>
