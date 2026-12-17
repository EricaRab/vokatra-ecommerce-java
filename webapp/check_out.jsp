<%@page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="product.*"%>
<%
    Object uid = session.getAttribute("user_id");
    if (uid == null) {
        response.sendRedirect("index.jsp?etat=2");
        return;
    }
    String orderError = (String) session.getAttribute("order_error");
    if (orderError != null) {
        session.removeAttribute("order_error");
    }
%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<link rel="stylesheet" type="text/css" href="checkOut.css" media="screen" />
	<title>Checkout</title>
    <link rel="stylesheet" type="text/css" href="responsive.css" media="screen" />
    <script src="responsive.js"></script>
</head>
<body>
		<div class="conn">
			<p id="text">Delivery Details</p>
			<p id="pay-note">Mobile payment is simulated for this demo.</p>
			<% if (orderError != null && !orderError.isEmpty()) { %>
				<p id="order-error"><%= Html.escape(orderError) %></p>
			<% } %>
			<form action="validate_order.jsp" method="POST">
				<input type="hidden" name="_csrf" value="<%= Csrf.token(session) %>">
				<div class="input">
					<input type="text" placeholder="Address of delivery" name="address" id="input" required maxlength="255">
					<input type="date" name="delivery_date" id="input" required>
				</div>
				<p id="pay-title">Payment method</p>
				<div class="pay-options">
					<label class="pay-option">
						<input type="radio" name="payment" value="Orange Money" required>
						<img src="pictures/om.png" alt="Orange Money" id="om">
					</label>
					<label class="pay-option">
						<input type="radio" name="payment" value="MVola" required>
						<img src="pictures/mvola.png" alt="MVola" id="mv">
					</label>
				</div>
				<button type="submit" name="submit" id="btn"><img src="pictures/finish.svg" alt="btn" id="btn" width="180" height="44"></button> 
			</form>
			<a href="viewKart.jsp" class="back-link">Back to cart</a>
		</div>
		<script>
			(function () {
				var input = document.querySelector('input[name="delivery_date"]');
				if (input) {
					var today = new Date();
					var month = String(today.getMonth() + 1).padStart(2, '0');
					var day = String(today.getDate()).padStart(2, '0');
					input.min = today.getFullYear() + '-' + month + '-' + day;
				}
			})();
		</script>
</body>
</html>
