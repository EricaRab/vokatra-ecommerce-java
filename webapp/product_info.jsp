<%@page import="java.sql.*,java.util.*"%>
<%@page import="product.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
 pageEncoding="UTF-8"%>
<%@ page import="java.io.*"%>
<%
    int id_product;
    try {
        id_product = Integer.parseInt(request.getParameter("id_product"));
    } catch (Exception e) {
        response.sendRedirect("search.jsp");
        return;
    }
    Product_info info = new Product_info();
    Product p = new Product();
    info = info.get_product_info_per_product(id_product);
    String productName = p.get_name(id_product);
    if (productName == null) {
        response.sendRedirect("search.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="StyleSheet" href="info.css" />
    <title>search result</title>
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

<div class="info-section">
    <div id="exit">     
        <a href="search.jsp"><img src="pictures/exit_info.png" alt="Back to search" width="25" height="25" id="exicon"></a>
    </div>   

    <div id="info">        
        <p id="name_product"><%= Html.escape(productName) %></p>   
        <% if (info.get_id_info() == 0) { %>
            <p id="desc">No nutritional information available for this product.</p>
        <% } else { %>
            <p id="desc"><%= Html.escape(info.get_description()) %></p>   
            <p id="nutriment">Calories: <%=info.get_calories()%> cal per 100g</p>   
            <p id="nutriment">Cholesterol: <%=info.get_cholesterol()%> cholesterol</p>   
            <p id="nutriment">Protein: <%=info.get_protein()%> g per 100g</p>   
        <% } %>
        <p id="nutriment">Price: <%= Html.price(p.get_price(id_product)) %> MGA / kg</p>
    </div>   
</div>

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