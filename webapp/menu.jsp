<%@page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@page import="java.sql.*,java.util.*"%>
<%@page import="product.*"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" type="text/css" href="menu_style.css" media="screen" />
    <title>Home</title>
    <link rel="stylesheet" type="text/css" href="responsive.css" media="screen" />
    <script src="responsive.js"></script>
</head>
<body>
 <div class="container">
        <div class="navBar">
            <a href="index.jsp"><img src="pictures/logo_vokatra.png" alt="logo" id="logo"> </a>
            <a href="index.jsp"><img src="pictures/close.png" id="close"></a>
        </div>
       
        <div class="options">
                <div class="text"><a href="search.jsp">Search</a></div>
                <div class="text"><a href="Connect.jsp">Log in</a></div>
                <div class="text"><a href="inscription_step1.jsp">Register</a></div>
                <div class="text"><a href="categories.jsp">Our categories</a></div>
                <div class="text"><a href="orders.jsp">My orders</a></div>
                <div class="text">
                    <form action="logOut.jsp" method="post" class="menu-logout-form">
                        <input type="hidden" name="_csrf" value="<%= Csrf.token(session) %>">
                        <button type="submit" class="menu-link-button">Log out</button>
                    </form>
                </div>
        </div>
</div>
</body>            
</html>