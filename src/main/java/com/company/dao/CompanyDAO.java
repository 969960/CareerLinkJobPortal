package com.company.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.company.model.C_User;
import com.employee.dao.DBConnection;

public class CompanyDAO {

    private static final String CHECK_USERNAME =
        "SELECT username FROM Login WHERE username = ?";

    private static final String INSERT_COMPANY = """
        INSERT INTO Com (CName, CAddress, CPost, CCriteria, 
        CUsername, CPassword, CEmail, CContact, CCutoff, ACutoff, LastDate)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    """;

    private static final String SELECT_COMPANY_NAME =
        "SELECT CName FROM Com WHERE CUsername = ?";

    private static final String UPDATE_COMPANY = """
        UPDATE Com SET 
        CName=?, CAddress=?, CPost=?, CCriteria=?, 
        CEmail=?, CContact=?, CCutoff=?, ACutoff=?, LastDate=? 
        WHERE CUsername=?
    """;

    private static final String UPDATE_JOBPROFILES_COMPANYNAME =
        "UPDATE jobProfiles SET CName=? WHERE CName=?";

    private static final String DELETE_COMPANY =
        "DELETE FROM Com WHERE CUsername=?";

    private static final String LIST_ALL_COMPANIES =
        "SELECT * FROM Com ORDER BY CName ASC";
    
    private static final String Get_Company_by_username =
    		"SELECT * FROM Com WHERE CUsername = ?";
    
    // 🧩 DAO METHODS
 

    // ✅ Check if username already exists
    public boolean usernameExists(String username) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(CHECK_USERNAME)) {

            ps.setString(1, username);
            return ps.executeQuery().next();

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // ✅ Insert new company
    public boolean insertCompany(C_User c) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT_COMPANY)) {

            ps.setString(1, c.getName());
            ps.setString(2, c.getAddress());
            ps.setString(3, c.getPost());
            ps.setString(4, c.getCriteria());
            ps.setString(5, c.getUsername());
            ps.setString(6, c.getPassword() != null ? c.getPassword() : "");
            ps.setString(7, c.getEmail());
            ps.setString(8, c.getContact());
            ps.setString(9, c.getCutOff());
            ps.setString(10, c.getACutOff());
            ps.setString(11, c.getLastDate());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // ✅ Get company name by username
    public String getCompanyIdByUsername(String username) {
        String jobId = null;
        String sql = "SELECT JobID FROM Company WHERE username=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, username);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                jobId = rs.getString("JobID"); // <- THIS IS CRITICAL
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return jobId;
    }


    // ✅ Update company details (and linked jobProfiles if name changes)
    public boolean updateCompany(C_User c, String oldCompanyName) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(UPDATE_COMPANY)) {

            ps.setString(1, c.getName());
            ps.setString(2, c.getAddress());
            ps.setString(3, c.getPost());
            ps.setString(4, c.getCriteria());
            ps.setString(5, c.getEmail());
            ps.setString(6, c.getContact());
            ps.setString(7, c.getCutOff());
            ps.setString(8, c.getACutOff());
            ps.setString(9, c.getLastDate());
            ps.setString(10, c.getUsername());

            int rows = ps.executeUpdate();

            // If company name changed, update jobProfiles table too
            if (rows > 0 && !c.getName().equals(oldCompanyName)) {
                try (PreparedStatement ps2 = con.prepareStatement(UPDATE_JOBPROFILES_COMPANYNAME)) {
                    ps2.setString(1, c.getName());
                    ps2.setString(2, oldCompanyName);
                    ps2.executeUpdate();
                }
            }

            return rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // ✅ Delete company by username
    public boolean deleteCompany(String username) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(DELETE_COMPANY)) {

            ps.setString(1, username);
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // ✅ List all companies
    public List<C_User> listAllCompanies() {
        List<C_User> list = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(LIST_ALL_COMPANIES);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                C_User c = new C_User();
                c.setName(rs.getString("CName"));
                c.setAddress(rs.getString("CAddress"));
                c.setPost(rs.getString("CPost"));
                c.setCriteria(rs.getString("CCriteria"));
                c.setUsername(rs.getString("CUsername"));
                c.setEmail(rs.getString("CEmail"));
                c.setContact(rs.getString("CContact"));
                c.setCutOff(rs.getString("CCutoff"));
                c.setACutOff(rs.getString("ACutoff"));
                c.setLastDate(rs.getString("LastDate"));
                list.add(c);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }
 // ✅ Get company details by username (for Edit Profile)
    public C_User getCompanyByUsername(String username) {
        C_User c = null; // declare the object here

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(Get_Company_by_username)) {

            ps.setString(1, username); // set parameter before execution
            try (ResultSet rs = ps.executeQuery()) { // execute after parameter set
                if (rs.next()) {
                    c = new C_User();
                    c.setName(rs.getString("CName"));
                    c.setAddress(rs.getString("CAddress"));
                    c.setPost(rs.getString("CPost"));
                    c.setCriteria(rs.getString("CCriteria"));
                    c.setUsername(rs.getString("CUsername"));
                    c.setEmail(rs.getString("CEmail"));
                    c.setContact(rs.getString("CContact"));
                    c.setCutOff(rs.getString("CCutoff"));
                    c.setACutOff(rs.getString("ACutoff"));
                    c.setLastDate(rs.getString("LastDate"));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return c;
    }

    public String getCompanyJobIdByUsername(String username) {
        String jobId = null;

        String sql = "SELECT * FROM com WHERE CUsername=?"; // fetch JobID from company table
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    jobId = rs.getString("CName"); // store JobID, not CName
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return jobId;
    }

    public boolean isUsernameExists(String username) {
        String sql = "SELECT username FROM login WHERE username=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next(); // true if username exists
            }
        } catch (Exception e) {
            e.printStackTrace();
            return true; // assume exists if error occurs
        }
    }

}
