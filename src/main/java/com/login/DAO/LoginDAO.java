package com.login.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.company.model.C_User;
import com.employee.dao.DBConnection;

public class LoginDAO {

    // Validate login credentials
   public String validateUser(String username, String password) {
        String status = null;
        String sql = "SELECT status FROM Login WHERE username = ? AND password = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                status = rs.getString("status"); // 'e' for employee, 'c' for company
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status; // returns null if login fails
    }
    // ✅ Insert company credentials into Login table
   public boolean insertLogin(String username, String password, String status) {
        String sql = "INSERT INTO Login (username, password, status) VALUES (?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, username);
            ps.setString(2, password);
            ps.setString(3, status);

            int rows = ps.executeUpdate();
            return rows > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
