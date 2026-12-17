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
                <div class="text"><a href="fruits.jsp">Our fruits</a></div>
                <div class="text"><a href="vegetables.jsp">Our vegetables</a></div>
                <div class="text"><a href="leguminous.jsp">Our leguminous</a></div>
                <div class="text"><a href="oilseeds.jsp">Our oilseeds</a></div>
        </div>
</div>
</body>            
</html>