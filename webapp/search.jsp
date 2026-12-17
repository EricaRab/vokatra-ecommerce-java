<%@page import="java.sql.*,java.util.*"%>
<%@page import="product.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
 pageEncoding="UTF-8"%>
<%@ page import="java.io.*"%>
<%
    String mail=(String)session.getAttribute("user_mail");
    Facts fact = new Facts();
    Facts[] all_facts = fact.view_facts();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="StyleSheet" href="style_search.css" />
    <title>search page</title>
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


    <div class="search_section">
        <img src="skins/back_img.jpg" alt="bg_img" width="1366" height="766" id="bg">
        <div class="logo">  
            <img src="pictures/logo_search_page.png"  width="600" height="351" alt="logo_search" id="logo_search">
        </div>

        <div class="searchBar_section">  
            <div class="searchBar">  
                <form method="GET" action="search_result.jsp">
                    <input type="text" name="nameProduct" id="search">
                    <button type="submit" id="search_btn"> <img src="pictures/search_btn.png"  width="23" height="23" alt="logo_search" id="search_btn">  </button>
                </form>
            </div>
            <img src="pictures/line_search.svg" id="line_search">
        </div>

        <div class="tags">  
            <a href="fruits.jsp"><img src="pictures/fruits.svg" id="tag" alt="Fruits"> </a>
            <a href="vegetables.jsp"><img src="pictures/vegetables.svg" id="tag" alt="Vegetables"> </a>
            <a href="leguminous.jsp"><img src="pictures/leguminous.svg" id="tag" alt="Leguminous"></a>
            <a href="oilseeds.jsp" class="tag-text">Oilseeds</a>
        </div>
    </div>

  
    <div class="facts"> 
      <p id="dyk"> Did you know ?  </p> 
        <div class="facts-line"> 
        <% for(int i = 0; i < Math.min(3, all_facts.length); i++) { %>
            <div class="f-container"> 
                <p id="text"> <%= Html.escape(all_facts[i].get_facts()) %> </p> 
            </div>
        <% } %> 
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