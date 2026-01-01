package com.Admin.listener;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ActiveUsersServlet")
public class ActiveUsersServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get active user count from listener
        int activeUsers = com.Admin.listener.ActiveUserListener.getActiveUsers();

        // Send as plain text
        response.setContentType("text/plain");
        response.getWriter().write(String.valueOf(activeUsers));
    }
}
