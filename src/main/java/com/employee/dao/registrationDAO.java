package com.employee.dao;

import com.employee.model.user;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class registrationDAO {

    private static final String INSERT_USER_DETAILS = """
        INSERT INTO Details 
        (Username,Password, Name, Gender, DateOfBirth, CollegeName, CollegePhone, CollegeEmail, Branch, Mark, Degree, Email_id,Telephone, Address, State,Pincode,Category)
        VALUES (?,?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    """;

    private static final String INSERT_EXPERIENCED = """
        INSERT INTO Experienced 
        (Username, ExpYears, Company, Designation, Salary, ComAddress)
        VALUES (?, ?, ?, ?, ?, ?)
    """;

    private static final String INSERT_LOGIN = "INSERT INTO Login (username, password, status) VALUES (?, ?, ?)";

    private static final String UPDATE_USER_DETAILS = """
        UPDATE Details SET 
        Name=?, CollegeName=?, CollegePhone=?, CollegeEmail=?, Branch=?, Mark=?, Degree=?, Email_id=?, Telephone=?, Address=?, State=?, Pincode=?, Category=? 
        WHERE Username=?
    """;

    private static final String CHECK_EXPERIENCE = "SELECT * FROM Experienced WHERE Username=?";
    private static final String UPDATE_EXPERIENCE = """
        UPDATE Experienced SET ExpYears=?, Company=?, Designation=?, Salary=?, ComAddress=? WHERE Username=?
    """;

    private static final String DELETE_EXPERIENCED = "DELETE FROM Experienced WHERE Username=?";
    private static final String DELETE_USER_DETAILS = "DELETE FROM Details WHERE Username=?";
    private static final String DELETE_LOGIN = "DELETE FROM Login WHERE username=?";
    private static final String LIST_ALL_USERS = "SELECT * FROM Details ORDER BY Name ASC";

    // Insert user
    public  boolean insertUser(user u) {
        boolean result = false;
        try (Connection con = DBConnection.getConnection()) {
            con.setAutoCommit(false);

            try (PreparedStatement ps = con.prepareStatement(INSERT_USER_DETAILS)) {
                ps.setString(1, u.getUsername());
                ps.setString(2, u.getPassword());
                ps.setString(3, u.getName());
                ps.setString(4, u.getGender());
                ps.setString(5, u.getDob());
                ps.setString(6, u.getCollege());
                ps.setString(7, u.getCollegePhone());
                ps.setString(8, u.getCollegeEmail());
                ps.setString(9, u.getBranch());
                ps.setDouble(10, u.getPercentDegree());
                ps.setString(11, u.getDegree());
                ps.setString(12, u.getEmail());
                ps.setString(13, u.getPhone());
                ps.setString(14, u.getAddress());
                ps.setString(15, u.getState());
                ps.setString(16, u.getPincode());
                ps.setString(17, u.getCategory());
                
                ps.executeUpdate();
            }

            if ("Experienced".equalsIgnoreCase(u.getCategory())) {
                try (PreparedStatement ps = con.prepareStatement(INSERT_EXPERIENCED)) {
                    ps.setString(1, u.getUsername());
                    ps.setInt(2, u.getExperience());
                    ps.setString(3, u.getCompany());
                    ps.setString(4, u.getDesignation());
                    ps.setDouble(5, u.getSalary());
                    ps.setString(6, u.getCompanyAddress());
                    ps.executeUpdate();
                }
            }

            try (PreparedStatement ps = con.prepareStatement(INSERT_LOGIN)) {
                ps.setString(1, u.getUsername());
                ps.setString(2, u.getPassword());
                ps.setString(3, "s");
                ps.executeUpdate();
            }

            con.commit();
            result = true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    // Update user
    public boolean updateUser(user u) {
        boolean result = false;
        try (Connection con = DBConnection.getConnection()) {
            con.setAutoCommit(false);

            try (PreparedStatement ps = con.prepareStatement(UPDATE_USER_DETAILS)) {
                ps.setString(1, u.getName());
                ps.setString(2, u.getCollege());
                ps.setString(3, u.getCollegePhone());
                ps.setString(4, u.getCollegeEmail());
                ps.setString(5, u.getBranch());
                ps.setDouble(6, u.getPercentDegree());
                ps.setString(7, u.getDegree());
                ps.setString(8, u.getEmail());
                ps.setString(9, u.getPhone());
                ps.setString(10, u.getAddress());
                ps.setString(11, u.getState());
                ps.setString(12, u.getPincode());
                ps.setString(13, u.getCategory());
                ps.setString(14, u.getUsername());
                ps.executeUpdate();
            }

            if ("Experienced".equalsIgnoreCase(u.getCategory())) {
                try (PreparedStatement psCheck = con.prepareStatement(CHECK_EXPERIENCE)) {
                    psCheck.setString(1, u.getUsername());
                    try (ResultSet rs = psCheck.executeQuery()) {
                        if (rs.next()) {
                            try (PreparedStatement psUpdate = con.prepareStatement(UPDATE_EXPERIENCE)) {
                                psUpdate.setInt(1, u.getExperience());
                                psUpdate.setString(2, u.getCompany());
                                psUpdate.setString(3, u.getDesignation());
                                psUpdate.setDouble(4, u.getSalary());
                                psUpdate.setString(5, u.getCompanyAddress());
                                psUpdate.setString(6, u.getUsername());
                                psUpdate.executeUpdate();
                            }
                        } else {
                            try (PreparedStatement psInsert = con.prepareStatement(INSERT_EXPERIENCED)) {
                                psInsert.setString(1, u.getUsername());
                                psInsert.setInt(2, u.getExperience());
                                psInsert.setString(3, u.getCompany());
                                psInsert.setString(4, u.getDesignation());
                                psInsert.setDouble(5, u.getSalary());
                                psInsert.setString(6, u.getCompanyAddress());
                                psInsert.executeUpdate();
                            }
                        }
                    }
                }
            }

            con.commit();
            result = true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    // Delete user
    public static boolean deleteUser(String username) {
        boolean result = false;
        try (Connection con = DBConnection.getConnection()) {
            con.setAutoCommit(false);

            try (PreparedStatement ps = con.prepareStatement(DELETE_EXPERIENCED)) {
                ps.setString(1, username);
                ps.executeUpdate();
            }

            try (PreparedStatement ps = con.prepareStatement(DELETE_USER_DETAILS)) {
                ps.setString(1, username);
                ps.executeUpdate();
            }

            try (PreparedStatement ps = con.prepareStatement(DELETE_LOGIN)) {
                ps.setString(1, username);
                ps.executeUpdate();
            }

            con.commit();
            result = true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    // Get user by username
    public user getUserByUsername(String username) throws SQLException {
        user u = null;

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT * FROM Details WHERE Username=?")) {

            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    u = new user();
                    u.setUsername(rs.getString("Username"));
                    u.setName(rs.getString("Name"));
                    u.setGender(rs.getString("Gender"));
                    u.setDob(rs.getString("DateOfBirth"));
                    u.setCollege(rs.getString("CollegeName"));
                    u.setCollegePhone(rs.getString("CollegePhone"));
                    u.setCollegeEmail(rs.getString("CollegeEmail"));
                    u.setBranch(rs.getString("Branch")); 
                    u.setPercentDegree(rs.getFloat("Mark"));
                    u.setDegree(rs.getString("Degree"));
                    u.setEmail(rs.getString("Email_id"));
                    u.setPhone(rs.getString("Telephone"));
                    u.setAddress(rs.getString("Address"));
                    u.setState(rs.getString("State"));
                    u.setPincode(rs.getString("Pincode"));
                    u.setCategory(rs.getString("Category"));

                    try (PreparedStatement ps2 = con.prepareStatement("SELECT * FROM Experienced WHERE Username=?")) {
                        ps2.setString(1, username);
                        try (ResultSet rs2 = ps2.executeQuery()) {
                            if (rs2.next()) {
                                u.setExperience(rs2.getInt("ExpYears"));
                                u.setCompany(rs2.getString("Company"));
                                u.setDesignation(rs2.getString("Designation"));
                                u.setSalary(rs2.getDouble("Salary"));
                                u.setCompanyAddress(rs2.getString("ComAddress"));
                                u.setCategory("Experienced");
                            } else {
                                u.setCategory("Fresher");
                            }
                        }
                    }
                }
            }
        }
        return u;
    }

    // List all users
    public static List<user> listAllUsers() {
        List<user> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(LIST_ALL_USERS);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                user u = new user();
                u.setUsername(rs.getString("Username"));
                u.setName(rs.getString("Name"));
                u.setEmail(rs.getString("Email_id"));
                u.setPhone(rs.getString("Telephone"));
                u.setCategory(rs.getString("Category"));
                list.add(u);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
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
