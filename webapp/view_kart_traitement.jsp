<%@page import="java.sql.*,java.util.*"%>
<%@page import="product.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
 pageEncoding="UTF-8"%>
<%@ page import="java.io.*"%>
<%
    if( session.getAttribute("user_id") == null)
    {
        response.sendRedirect("index.jsp?etat="+2);    
    }    
    else
    {
        response.sendRedirect("viewKart.jsp");    
    }
%>