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
    int id_client = (Integer) uid;
    Kart kart = new Kart();
    kart.delete_kart(id_client);
    response.sendRedirect("viewKart.jsp");
%>
