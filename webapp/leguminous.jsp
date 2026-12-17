<%@page import="java.sql.*,java.util.*"%>
<%@page import="product.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
 pageEncoding="UTF-8"%>
<%@ page import="java.io.*"%> 

<%
    Product products = new Product();
    Product[] leguminous = products.get_product_per_cat(3);
%>

<!DOCTYPE html>
<html>
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" type="text/css" href="list.css" media="screen" />

	<title>leguminous</title>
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

    <div class="titre">
        <div class="left">
            <div id="title-left">Our leguminous</div>
        </div>
        <div class="right">
            <form method="GET" action="search_result.jsp">
                <button type="submit" id="search_btn"> <img src="pictures/search_btn.png"  width="23" height="23" alt="logo_search" id="search_btn">  </button>
                <input type="text" name="nameProduct" id="search">
            </form>
        </div>
    </div>

    <div class="list_section">
        <% for(int i = 0; i<leguminous.length; i++ ) { %>
            <form method="post" action="addKart.jsp">
                <input type="hidden" name="_csrf" value="<%= Csrf.token(session) %>">
                <div class="product_kart">
                    <div class="kart_left">
                        <img src="<%= Html.escape(leguminous[i].get_picture()) %>" alt="kart" class="product_pic" width="178.67" height="127.34" onerror="this.onerror=null;this.src='pictures/placeholder-product.svg';">
                    </div>
                    <div class="kart_right">
                        <a href="product_info.jsp?id_product=<%=leguminous[i].get_id_product()%>"> <img src="pictures/info.svg" alt="kart" id="info"> </a>
                        <p id="name"> <%= Html.escape(leguminous[i].get_product_name()) %></p>
                        <p id="price"> <%=Html.price(leguminous[i].get_price())%> MGA / kg*</p>
                    
                        <input type="hidden" name="id_product" value="<%= leguminous[i].get_id_product() %>">
                                                <div class="qtt_kart">
                            <input type="number" class="quantity" name="qtt" id="qtt" min="1" max="20" value="1" required>
                            <button type="submit" id="btn"> <img src="pictures/add_kart.svg" alt="kart" id="kart_btn"> </button>
                        </div>
                    </div>
                </div>
            </form>
        <%  } %>

        <div class="go-to-kart">
            <img src="pictures/go-to-cart.svg" alt="kart" id="gtc"> 
        </div>
    </div>
</div>
</body>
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