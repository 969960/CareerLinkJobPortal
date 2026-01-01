package com.login.WEB;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.employee.dao.DBConnection;

@WebServlet("/ChangeCompanyPassword")
public class ChangePasswordServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession(false);

        // ✅ Check session
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("Login.jsp?msg=Please login first");
            return;
        }

        String username = (String) session.getAttribute("username");
        String oldPassword = request.getParameter("oldPassword").trim();
        String newPassword = request.getParameter("newPassword").trim();
        String confirmPassword = request.getParameter("confirmPassword").trim();


       

        try (Connection con = DBConnection.getConnection()) {

            // 1️⃣ Verify old password
            String checkSql = "SELECT password FROM Login WHERE username=?";
            try (PreparedStatement ps = con.prepareStatement(checkSql)) {
                ps.setString(1, username);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        String currentPassword = rs.getString("password");
                        System.out.println("DB password: '" + currentPassword + "'");
                        System.out.println("Entered old password: '" + oldPassword + "'");

                        if (!currentPassword.trim().equals(oldPassword.trim())) {
                            response.sendRedirect("Company_Change_Password.jsp?msg=Old password is incorrect");
                            return;
                        

                        }
                    } else {
                        System.out.println("⚠️ User not found in DB");
                        response.sendRedirect("Company_Change_Password.jsp?msg=User not found");
                        return;
                    }
                }
            }

            // 2️⃣ Verify new password matches confirm password
            if (!newPassword.equals(confirmPassword)) {
                System.out.println("⚠️ New password and confirm password do not match");
                response.sendRedirect("Company_Change_Password.jsp?msg=New password and confirm password do not match");
                return;
            }

            // 3️⃣ Update password in DB
            String updateSql = "UPDATE Login SET password=? WHERE username=?";
            try (PreparedStatement ps = con.prepareStatement(updateSql)) {
                ps.setString(1, newPassword);
                ps.setString(2, username);
                int rows = ps.executeUpdate();

                if (rows > 0) {
                    System.out.println("✅ Password updated successfully for user: " + username);
                    response.sendRedirect("Company_Change_Password.jsp?msg=Password updated successfully");
                } else {
                    System.out.println("❌ Failed to update password for user: " + username);
                    response.sendRedirect("Company_Change_Password.jsp?msg=Failed to update password");
                }
            }
         // 3️⃣ Update password in Login table
            String updateLoginSql = "UPDATE Login SET password=? WHERE username=?";
            try (PreparedStatement ps = con.prepareStatement(updateLoginSql)) {
                ps.setString(1, newPassword);
                ps.setString(2, username);
                int rows = ps.executeUpdate();
                System.out.println("Login table rows affected: " + rows);
            }

            // 4️⃣ Update password in Details table (if it has a password column)
            String updateDetailsSql = "UPDATE details SET Password=? WHERE Username=?";
            try (PreparedStatement ps = con.prepareStatement(updateDetailsSql)) {
                ps.setString(1, newPassword);
                ps.setString(2, username);
                int rows = ps.executeUpdate();	
                System.out.println("Details table rows affected: " + rows);
            }

            // 5️⃣ Redirect
            response.sendRedirect("Company_Change_Password.jsp?msg=Password updated successfully");


        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("Company_Change_Password.jsp?msg=Error: " + e.getMessage());
        }
    }
}
