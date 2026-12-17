<%@page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.*,product.*"%>
<%
    Object uid = session.getAttribute("user_id");
    if (uid == null) {
        response.sendRedirect("index.jsp?etat=2");
        return;
    }
    int idClient = (Integer) uid;
    String reference = request.getParameter("ref");
    OrderLine[] lines = new Orders().get_order(idClient, reference);
    if (lines.length == 0) {
        response.sendRedirect("orders.jsp");
        return;
    }
    float total = 0f;
    for (OrderLine line : lines) {
        total += line.getTotalPrice();
    }
    OrderLine first = lines[0];
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="order.css">
    <title>Order confirmed</title>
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
        <p class="eyebrow">Thank you</p>
        <h1>Order confirmed</h1>
        <p class="reference">Reference: <strong><%= Html.escape(first.getPaymentReference()) %></strong></p>

        <div class="order-meta">
            <div>
                <span>Delivery address</span>
                <strong><%= Html.escape(first.getDeliveryAddress()) %></strong>
            </div>
            <div>
                <span>Delivery date</span>
                <strong><%= Html.escape(first.getDeliveryDate()) %></strong>
            </div>
            <div>
                <span>Payment</span>
                <strong><%= Html.escape(first.getPaymentMethod()) %> (simulated)</strong>
            </div>
        </div>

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

        <p class="simulated-note">Payment status: simulated. No real mobile-money transaction was made.</p>
        <div class="order-actions">
            <a class="primary-link" href="orders.jsp">My orders</a>
            <a class="secondary-link" href="index.jsp">Continue shopping</a>
        </div>
    </div>
</div>
</body>
</html>
