package com.Admin.dao;

import java.sql.*;
import java.util.*;

public class AdminDashboardDAO {
    private Connection conn;

    public AdminDashboardDAO() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/careerlink", "root", "@@@pSKUMBHAR24"
            );
        } catch(Exception e) {
            e.printStackTrace();
        }
    }

    public Map<String, Integer> getDashboardStats() {
        Map<String, Integer> stats = new HashMap<>();
        try {
            Statement st = conn.createStatement();

            ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM DETAILS");
            rs.next(); stats.put("users", rs.getInt(1));

            rs = st.executeQuery("SELECT COUNT(*) FROM COM");
            rs.next(); stats.put("companies", rs.getInt(1));

            rs = st.executeQuery("SELECT COUNT(*) FROM JOBPROFILES");
            rs.next(); stats.put("jobs", rs.getInt(1));

        } catch(Exception e) {
            e.printStackTrace();
        }
        return stats;
    }
}
