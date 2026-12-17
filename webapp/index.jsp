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
    <link rel="stylesheet" type="text/css" href="homepage_style.css" media="screen" />
    <title>Home</title>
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

    <div class="hero_section">
        <img src="skins/back_img.jpg" alt="bg_img" width="1366" height="766" id="bg">
        <div class="catchP">
            What are you looking to buy today ?
        </div>
        <a href="search.jsp"><img src="pictures/search-btn.png" id="search-btn"> </a>
    </div>
   

    <div class="second_section">
        <div class="text"> 
            All of our products come from
            <br/>
            local Malagasy farmers.
        </div>
        <a href="#"><img src="pictures/btn_down.svg" id="down_btn"></a>
    </div>    
    <div class="product_section">
     


    <p id="cat-title"> Categories </p>
        <div class="product_kart">
            <div class="product">
                <img src="pictures/pic1.png" alt="fruits" id="pic">
                <p id="title"> Fruits </p>
                <a href="fruits.jsp?"><img src="pictures/see_list_btn.png" alt="leguminous" id="seeList"></a>
            </div>

            <div class="product">
                <img src="pictures/pic2.png" alt="vegetables" id="pic">
                <p id="title"> Vegetables </p>
                <a href="vegetables.jsp?"><img src="pictures/see_list_btn.png" alt="leguminous" id="seeList"></a>
            </div>

            <div class="product">
                <img src="pictures/pic3.png" alt="leguminous" id="pic">
                <p id="title"> Leguminous </p>
                <a href="leguminous.jsp?"><img src="pictures/see_list_btn.png" alt="leguminous" id="seeList"></a>
            </div>
        </div>
    </div>
</div>
</body>

<% if(request.getParameterMap().containsKey("etat")) { %>
    <div id="pop_up">        
        <a href="index.jsp"><img src="pictures/exit.png" id="exit" alt="login" /></a>
        <p id="signIn"> 
        You need to  <br/>
        sign in to   <br/>
        your account  </p>
        <a href="Connect.jsp"><img src="pictures/log_in_btn.svg" id="login" alt="login"/></a>
    </div>         
<%  } %>

<div class="footer">
    <img src="pictures/smaller_logo.png" id="smaller_logo" alt="fb" />
    <img src="pictures/line.svg" id="line" alt="line" />
    <div id="contact" >
        <div id="nb1" >
            +261 30 00 000 00
        </div>
        <div id="nb2" >
            +261 30 00 000 00
        </div>
    </div>
    <div id="address"  >
        <div id="add1" >
            Alarobia, Antananarivo 101
        </div>
        <div id="add2" >
            hmu@vokatra.mg
        </div>
    </div>
    <div class="contact_logos"  >
        <div id="meta">
            <img src="skins/meta.png" id="meta" alt="fb"/>
        </div>
        <div id="fb"  >
            <img src="skins/fb.png" id="fb" />
        </div>
        <div id="ig"  >
            <img src="skins/ig.png" id="ig" />
        </div>
	</div>	
</div> 

</html>