<%@page import="java.sql.*,java.util.*"%>
<%@page import="product.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
 pageEncoding="UTF-8"%>
<%
    Object uid = session.getAttribute("user_id");
    if (uid == null) {
        response.sendRedirect("Connect.jsp");
        return;
    }
    if (!"POST".equalsIgnoreCase(request.getMethod()) || !Csrf.isValid(request)) {
        response.sendRedirect("viewKart.jsp?error=csrf");
        return;
    }

    try {
        int id_client = (Integer) uid;
        int qtt = Integer.parseInt(request.getParameter("qtt"));
        int id_product = Integer.parseInt(request.getParameter("id_product"));

        if (qtt < 1) {
            qtt = 1;
        } else if (qtt > 20) {
            qtt = 20;
        }

        Kart kart = new Kart();
        boolean added = kart.add_kart(id_product, qtt, id_client);
        response.sendRedirect(added ? "viewKart.jsp" : "viewKart.jsp?error=stock");
    } catch (NumberFormatException e) {
        response.sendRedirect("viewKart.jsp?error=invalid");
    }
%>
