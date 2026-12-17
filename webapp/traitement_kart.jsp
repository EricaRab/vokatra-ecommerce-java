<%@page import="java.sql.*,java.util.*"%>
<%@page import="product.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
 pageEncoding="UTF-8"%>
<%@ page import="java.io.*"%>
<%
    // Compatibilité : l'ajout au panier se fait désormais en POST via addKart.jsp.
    if (session.getAttribute("user_id") == null) {
        response.sendRedirect("Connect.jsp");
    } else {
        response.sendRedirect("viewKart.jsp");
    }
%>
