package com.admin_web;

import java.io.IOException;
import java.util.Map;
import javax.servlet.*;
import javax.servlet.http.*;

import com.Admin.dao.AdminDashboardDAO;

public class AdminDashboardServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        if(session.getAttribute("admin") == null) {
            response.sendRedirect("AdminLogin.jsp");
            return;
        }

        AdminDashboardDAO dao = new AdminDashboardDAO();
        Map<String, Integer> stats = dao.getDashboardStats();

        request.setAttribute("stats", stats);
        RequestDispatcher rd = request.getRequestDispatcher("AdminDashboard.jsp");
        rd.forward(request, response);
    }
}
