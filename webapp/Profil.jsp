<%@page import="java.sql.*"%>
<%@page import="java.io.*"%>
<%@page import ="java.util.*"%>
<%@page import="product.*"%>

<%
	Object mailObj = session.getAttribute("user_mail");
	if (mailObj == null) {
		response.sendRedirect("index.jsp?etat=2");
		return;
	}
	String mail = (String) mailObj;
	Users user = new Users().get_user(mail);
	if (user == null) {
		session.invalidate();
		response.sendRedirect("index.jsp?etat=2");
		return;
	}
 %>

<!DOCTYPE html>
<html>
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<link rel="StyleSheet" href="profile.css" />
	<title>Profil</title>
    <link rel="stylesheet" type="text/css" href="responsive.css" media="screen" />
    <script src="responsive.js"></script>
</head>
<body>
<div class="container">

    <div class="navBar">
        <a href="index.jsp"><img src="pictures/logo_vokatra.png" alt="logo" id="logo"> </a>
        <a href="verification_connection.jsp"><img src="pictures/profile.png" id="prof"></a>
        <a href="view_kart_traitement.jsp"><img src="pictures/kart.png" id="kart"></a>
        <a href="menu.jsp"><img src="pictures/burger.png" id="burg"></a>
    </div>


	<div class="profile-info">
		<p id="acc">Your account</p>
		<p id="un"><%= Html.escape(user.get_user_name()) %></p>

		<p id="title">Personal Information</p>
		<p>Full name : <%= Html.escape(user.get_first_name()) %> <%= Html.escape(user.get_last_name()) %></p>
		<p> Birthday : <%= Html.escape(user.get_birthdate()) %></p>
		<p> Address : <%= Html.escape(user.get_address()) %></p>
		<p> Gender : <%= Html.escape(user.get_gender()) %></p>

		<p id="title">Delivery Information</p>
		<p>Phone : <%= Html.escape(user.get_phone()) %></p>
		<p>Current Delivery Address : <%= Html.escape(user.get_address()) %></p>
		<p><a class="orders-link-inline" href="orders.jsp">View my orders</a></p>
	</div> 	
	<form action="logOut.jsp" method="post" class="logout-form">
		<input type="hidden" name="_csrf" value="<%= Csrf.token(session) %>">
		<button type="submit" class="logout-button"><img src="pictures/log_out.svg" alt="Log out" id="lo" width="180" height="42"></button>
	</form>


</body>
</div> 

<div class="footer">
        <img src="pictures/smaller_logo.png" id="smaller_logo" alt="fb" />
        <img src="pictures/line.svg" id="line" alt="line" />
        
        <div id="contact"  >
            <div id="nb1" > +261 30 00 000 00 </div>
            <div id="nb2" > +261 30 00 000 00 </div>
        </div>

        <div id="address"  >
            <div id="add1" > Alarobia, Antananarivo 101</div>
            <div id="add2" > hmu@vokatra.mg </div>
        </div>

        <div class="contact_logos"  >
            <div id="meta"> <img src="skins/meta.png" id="meta" alt="fb"/> </div>
            <div id="fb"  > <img src="skins/fb.png" id="fb" /> </div>
            <div id="ig"  > <img src="skins/ig.png" id="ig" /> </div>
        </div>	
</div> 

</html>