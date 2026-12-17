<%@page import="java.sql.*"%>
<%@page import="java.io.*"%>
<%@page import="java.util.*"%>
<%@page import="product.*"%>
<%
		if (!"POST".equalsIgnoreCase(request.getMethod()) || !Csrf.isValid(request)) {
			response.sendRedirect("Connect.jsp?etat=4");
			return;
		}
		if (LoginThrottle.isBlocked(session)) {
			response.sendRedirect("Connect.jsp?etat=3");
			return;
		}

		String mail = request.getParameter("mail");
		String password = request.getParameter("password");

		if (mail == null || password == null || mail.trim().isEmpty() || password.isEmpty()) {
			response.sendRedirect("Connect.jsp?etat=0");
			return;
		}

		Users user = new Users();
		Boolean connected = user.connect_user(mail.trim(), password);
		if (Boolean.TRUE.equals(connected)) {
			LoginThrottle.reset(session);
			request.changeSessionId();
			Csrf.rotate(session);
			session.setAttribute("user_mail", mail.trim());
			user = user.get_user(mail.trim());
			session.setAttribute("user_id", user.get_id_user());
			response.sendRedirect("Profil.jsp");
		} else {
			LoginThrottle.recordFailure(session);
			response.sendRedirect("Connect.jsp?etat=0");
		}
%>
