package com.login.WEB;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.company.dao.CompanyDAO;
import com.employee.dao.DBConnection;

@WebServlet("/Login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        String sql = "SELECT status FROM Login WHERE username=? AND password=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, username);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String status = rs.getString("status");

                    // Store session
                      HttpSession session = request.getSession();
                    session.setAttribute("username", username);
                    session.setAttribute("CName", username);
                    session.setAttribute("status", status);
                    
                    
                    
                    
                    
//                  // After validating user credentials  use for admin

                 // After validating credentials
                    session.setAttribute("username", username);
                    session.setAttribute("loggedIn", true);

                    // Increment active user count safely
                    com.Admin.listener.ActiveUserListener.increment(username);
                    session.setAttribute("activeUserCounted", true);  // mark this session as counted


                	
                	
                	
                	
                    if ("c".equalsIgnoreCase(status)) {
                        String jobId = new CompanyDAO().getCompanyJobIdByUsername(username); 
                        session.setAttribute("jobid", jobId);  
                        session.setAttribute("CName", jobId);  
                        System.out.println("'===="+jobId);
                        session.setAttribute("username", username);
                        session.setAttribute("status", status);
                        
                   

                        response.sendRedirect("Company_Home_Page.jsp");
                        
                    } else if ("s".equalsIgnoreCase(status)) {
                    	
                    	
                        response.sendRedirect("Employee_Home_Page.jsp");
                        

                    } else if ("A".equalsIgnoreCase(status) || "a".equalsIgnoreCase(status)  ) {  // <-- Admin login added
                        session.setAttribute("username", username);
                        session.setAttribute("status", status);
//                     // After validating user credentials  use for admin
//                        session.setAttribute("loggedIn", true);    // logged-in user

                        response.sendRedirect("AdminDashboard.jsp");

                    } else {
                        response.sendRedirect("Login.jsp");
                    }


                } else {
                	
                    response.sendRedirect("Login.jsp?error=invalid");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("index.jsp?error=exception");
        }
    }
}
