<%@page import="java.sql.*,java.util.*"%>
<%@page import="product.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
 pageEncoding="UTF-8"%>
<%
    if (!"POST".equalsIgnoreCase(request.getMethod()) || !Csrf.isValid(request)) {
        response.sendRedirect("Connect.jsp?etat=4");
        return;
    }
    session.invalidate();
    response.sendRedirect("index.jsp");
%>
