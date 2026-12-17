<%@page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="product.*"%>
<!DOCTYPE html>
<html>
<head>
	<title>Vokatra_website</title>
	<meta charset="UTF-8"> 
	<link rel="stylesheet" type="text/css" href="sign_in.css">
    <link rel="stylesheet" type="text/css" href="responsive.css" media="screen" />
    <script src="responsive.js"></script>
</head>
<body>

	<div class="conn">
		<div class="pic"><a href="index.jsp"><img src="pictures/logo_black.png" alt="btn" id="" width="251" height="147"></a></div>

		<p id="text"> Join us in 2 steps and get a <br> taste of our fresh products ! </p>
		<div class="bloc">
			<form action="inscription_step2.jsp" method="post" onsubmit="return checkPasswords();">
				<input type="hidden" name="_csrf" value="<%= Csrf.token(session) %>">
				<p id="first"> <input type="text" name="user_name" placeholder="Username" id="input" required minlength="3" maxlength="50">
				<input type="email" name="email" placeholder="Email"id="input" required>  </p>
				<p id="first">
				<input type="password" name="psw" placeholder="Password"id="input" required minlength="6">
				<input type="password" name="cpsw" placeholder="Confirm Password"id="input" required minlength="6">   </p>
				<button  type= "submit"  id="btn"><img src="pictures/next.svg" alt="btn" width="180" height="44"></button>
			</form>
		</div>
		<p id="notice"> By creating an account, you agree to Vokatra.mg's  <br>
		Conditions of Use and Privacy Notice. </p>
	</div>
	<script>
		function checkPasswords() {
			var p = document.querySelector('input[name="psw"]').value;
			var c = document.querySelector('input[name="cpsw"]').value;
			if (p !== c) {
				alert('Passwords do not match.');
				return false;
			}
			return true;
		}
	</script>
</body>
</html>