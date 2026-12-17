<%@page import="java.sql.*,java.util.*"%>
<%@page import="product.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
 pageEncoding="UTF-8"%>
<%@ page import="java.io.*"%>
<%
    Object uid = session.getAttribute("user_id");
    if (uid == null) {
        response.sendRedirect("index.jsp?etat=2");
        return;
    }
    int id_client = (Integer) uid;
    Kart kart = new Kart();
    Product p = new Product();
    Kart[] allKarts = kart.get_kart(id_client);
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <LINK href="kart.css" rel="stylesheet" type="text/css">
    <title>kart</title>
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

    <div class="title-list">  
        <img src="pictures/yourCart.svg" alt="product" width="211" height="45">
        <a href="index.jsp"><img src="pictures/outCart.svg" alt="" width="40" height="40"></a>
        <form action="removeAll.jsp" method="post" style="display:inline;margin:0;">
            <input type="hidden" name="_csrf" value="<%= Csrf.token(session) %>">
            <button type="submit" class="icon-button" title="Empty cart"><img src="pictures/remove-all.svg" alt="rmvall" width="42.5" height="42.5"></button>
        </form>
    </div>

    <%
        String flash = request.getParameter("error");
        if ("stock".equals(flash)) {
    %>
        <p class="flash error">Not enough stock for this product, or it is no longer available.</p>
    <%  } else if ("csrf".equals(flash)) { %>
        <p class="flash error">Your session has expired. Please try again.</p>
    <%  } else if ("invalid".equals(flash)) { %>
        <p class="flash error">Invalid product or quantity.</p>
    <%  } %>

    <div class="kart-list">  
        <%  for(int i = 0; i< allKarts.length; i++) { %>
                <form action="remove.jsp" method="post">
                <input type="hidden" name="_csrf" value="<%= Csrf.token(session) %>">
                <div class="kart">
                    <img src="<%= Html.escape(p.get_pic(allKarts[i].get_id_product())) %>" alt="product" width="194" height="138" id="product-picture" onerror="this.onerror=null;this.src='pictures/placeholder-product.svg';">
                    <p id="name"> <%= Html.escape(p.get_name(allKarts[i].get_id_product())) %></p>
                    <p id="price"> <%=Html.price(allKarts[i].get_price())%> MGA / kg</p>
                    <p id="price"> qtt : <%out.println(allKarts[i].get_quantity());%></p>
                    <p id="tp"> <%=Html.price(allKarts[i].get_total_price())%> MGA</p> 
                    <input type="hidden" name="id_kart" id="hide" value="<%= allKarts[i].get_id_kart() %>" >
                    <button type="submit" id="btn_remove">  <img src="pictures/remove.svg" alt="product" width="35" height="35"> </button>
                    </div>
                </form>
        <% } %> 
        <% if (allKarts.length == 0) { %>
            <p class="empty-cart">Your cart is empty.</p>
        <% } %>
    </div>

    <div class="total_price">
        <p id="ttl-prc"> Current total <%=Html.price(kart.sum_price(id_client))%> MGA </p>
        <a href="orders.jsp" class="orders-link">My orders</a>
    </div>

    <div class="validate">
        <a href="search.jsp"><img src="pictures/add_more_kart.svg" alt="product" width="516" height="171"></a>
        <a href="check_out.jsp"><img src="pictures/proceed-co.svg" alt="product" width="516" height="171"></a>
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