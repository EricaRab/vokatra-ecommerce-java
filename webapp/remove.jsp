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
        int idKart = Integer.parseInt(request.getParameter("id_kart"));
        Kart kart = new Kart();
        kart.delete_kart_line(idKart, id_client);
    } catch (NumberFormatException e) {
        // identifiant invalide : rien à supprimer
    }

    response.sendRedirect("viewKart.jsp");
%>
