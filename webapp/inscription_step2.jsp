<%@page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.sql.*,java.util.*,product.*"%>
<% 
		if (!Csrf.isValid(request)) {
			response.sendRedirect("inscription_step1.jsp");
			return;
		}

		boolean error = false;
		String errorMessage = "";

		String step1Username = request.getParameter("user_name");
		if (!request.getParameterMap().containsKey("inscrit")
			&& (step1Username == null || step1Username.trim().isEmpty()))
		{
			response.sendRedirect("inscription_step1.jsp");
			return;
		}

		if (request.getParameterMap().containsKey("inscrit"))
		{
			String Username= request.getParameter("user_name");
			String Email= request.getParameter("email");
			String Password= request.getParameter("psw");
			String Firstname = request.getParameter("first_name");
			String Lastname = request.getParameter("last_name");
			String Adress = request.getParameter("adress");
			String birth = request.getParameter("date_birth");
			String Gender = request.getParameter("gender");
			String Phone_number = request.getParameter("phone_number");

			if (Username == null || Username.trim().isEmpty()
				|| Email == null || Email.trim().isEmpty()
				|| Password == null || Password.isEmpty()
				|| Firstname == null || Firstname.trim().isEmpty()
				|| Lastname == null || Lastname.trim().isEmpty()
				|| Adress == null || Adress.trim().isEmpty()
				|| birth == null || birth.trim().isEmpty()
				|| Gender == null || Gender.trim().isEmpty()
				|| (!Gender.equals("f") && !Gender.equals("m"))
				|| Phone_number == null || Phone_number.trim().isEmpty())
			{
				error = true;
				errorMessage = "Please fill in all the fields.";
			}
			else if (Username.trim().length() < 3 || Username.trim().length() > 50)
			{
				error = true;
				errorMessage = "Username must be between 3 and 50 characters.";
			}
			else if (!Email.contains("@") || Email.length() > 120)
			{
				error = true;
				errorMessage = "Please enter a valid e-mail address.";
			}
			else if (Password.length() < 6 || Password.length() > 72)
			{
				error = true;
				errorMessage = "Password must be between 6 and 72 characters.";
			}
			else if (Adress.trim().length() > 255 || birth.trim().length() != 10)
			{
				error = true;
				errorMessage = "Please check the address and date of birth.";
			}
			else
			{
				try
				{
					Users user= new Users();
					user.add_user(Firstname.trim(), Lastname.trim(), Gender, birth,
						Username.trim(), Email.trim(), Phone_number.trim(), Password, Adress.trim());
					response.sendRedirect("Connect.jsp");
					return;
				}
				catch (Exception e)
				{
					error = true;
					errorMessage = "This username or e-mail is already used.";
				}
			}
		}
%>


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
	<div class="pic"><a href="index.jsp"><img src="pictures/logo_black.png" alt="btn" id="" width="251" height="147"></div></a>
		<h1 id="text2"> Step 2 <br> Personal Information </h1>
		<% if (error) { %>
			<p id="notice" style="color:#b00020; font-weight:600;"><%=Html.escape(errorMessage)%></p>
		<% } %>
		<form action="inscription_step2.jsp?inscrit=1" method="post">
			<input type="hidden" name="_csrf" value="<%= Csrf.token(session) %>">
			<p id="first"> <input id="input" type="text" name="first_name" placeholder="First name" required>
			<input id="input" type="text" name="last_name" placeholder="Last Name" required>   </p>
			<p id="first">
			<input id="input" type="text" name="adress" placeholder="Address" required>
			<input id="inputdate" type="date" name="date_birth" placeholder="Date of birth" required>
			</p>
			<p id="first">
			<select id="input" name="gender" required>
				<option value="" disabled selected> Gender </option>
				<option value ="f"> F </option>
				<option value ="m"> M </option>
			</select>
			<input id="input" type="text" name="phone_number" placeholder="Phone Number" required>
			</p>
			<button  type= "submit"  id="btn"><img src="pictures/sign_up.svg" alt="btn" width="180" height="44"></button>
			<input type="hidden" name="user_name" value="<%=Html.escape(request.getParameter("user_name"))%>">
			<input type="hidden" name="email" value="<%=Html.escape(request.getParameter("email"))%>">
			<input type="hidden" name="psw" value="<%=Html.escape(request.getParameter("psw"))%>">

		</form>
		<p id="notice"> By creating an account, you agree to Vokatra.mg's 
		  <br>Conditions of Use and Privacy Notice. </p>
	</div>
</body>
</html>