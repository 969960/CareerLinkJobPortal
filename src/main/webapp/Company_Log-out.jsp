<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // ✅ Invalidate the current session if it exists
    if (session != null) {
        session.invalidate();
    }

    // ✅ Optional: clear cache to prevent "Back button" access
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
    response.setHeader("Pragma", "no-cache"); // HTTP 1.0
    response.setDateHeader("Expires", 0); // Proxies

    // ✅ Redirect to Login page with logout message
    response.sendRedirect("index.jsp?logout=1");
%>
