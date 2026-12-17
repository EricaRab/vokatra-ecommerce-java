<%@page import="java.sql.*,java.util.*,java.net.*"%>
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
    try {
        OrderResult result = kart.validate_order(
            id_client,
            request.getParameter("address"),
            request.getParameter("delivery_date"),
            request.getParameter("payment")
        );
        if (result.isSuccess()) {
            response.sendRedirect("order_confirmation.jsp?ref="
                + URLEncoder.encode(result.getReference(), "UTF-8"));
        } else {
            session.setAttribute("order_error", result.getMessage());
            response.sendRedirect("check_out.jsp");
        }
    } catch (Exception e) {
        session.setAttribute("order_error", "The order could not be saved. Please try again.");
        response.sendRedirect("check_out.jsp");
    }
%>
