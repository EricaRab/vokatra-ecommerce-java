<%@page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="product.*"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<link rel="stylesheet" type="text/css" href="connection.css" media="screen" />
	<title>log in</title>
    <link rel="stylesheet" type="text/css" href="responsive.css" media="screen" />
    <script src="responsive.js"></script>
</head>
<body>
		<div class="conn">
			<div class="pic"><img src="pictures/logo_black.png" alt="btn" id="" width="251" height="147"></div>
			<p id="text">Sign in to vokatra.mg
			<br/> and discover our local products !</p>
			<% if ("0".equals(request.getParameter("etat"))) { %>
				<p id="notice" style="color:#b00020; font-weight:600;">Invalid e-mail or password.</p>
			<% } else if ("3".equals(request.getParameter("etat"))) { %>
				<p id="notice" style="color:#b00020; font-weight:600;">Too many attempts. Please try again in a few minutes.</p>
			<% } else if ("4".equals(request.getParameter("etat"))) { %>
				<p id="notice" style="color:#b00020; font-weight:600;">Your session has expired. Please try again.</p>
			<% } %>
			<form action="Traitement.jsp" method="POST">
				<input type="hidden" name="_csrf" value="<%= Csrf.token(session) %>">
				<div class="input">
					<input type="email" placeholder="Email " name="mail" id="input" required>
					<input type="password" placeholder="Password" name="password" id="input" required>
				</div>
					<button type="submit" name="submit" id="btn"><img src="pictures/log_in_btn.svg" alt="btn" id="btn" width="180" height="44"></button> 
			
			</form>
			<p id="createAcc">Don't have an account?<a href="inscription_step1.jsp"> Create Account </a> </p>
		</div>
</body>
</html>
