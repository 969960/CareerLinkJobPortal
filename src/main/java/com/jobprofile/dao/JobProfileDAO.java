package com.jobprofile.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import com.employee.dao.DBConnection;
import com.jobprofile.model.JobProfile;

public class JobProfileDAO {

    private static final String INSERT_JOB_SQL =
        "INSERT INTO jobProfiles (CName, jobTitle, experience, salary, minPercentage, yop, NoOfVac, LastDate, criteria, description) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
    
    private static final String UPDATE_JOB_SQL =
        "UPDATE jobProfiles SET CName=?, jobTitle=?, experience=?, salary=?, minPercentage=?, yop=?, NoOfVac=?, LastDate=?, criteria=?, description=? WHERE id=?";
    
    private static final String DELETE_JOB_SQL =
        "DELETE FROM jobProfiles WHERE id=?";
    
    private static final String SELECT_BY_ID_SQL =
        "SELECT * FROM jobProfiles WHERE id=?";
    
    private static final String SELECT_BY_COMPANY_SQL =
        "SELECT * FROM jobProfiles WHERE CName=?";
    
    private static final String SELECT_ALL_SQL =
        "SELECT * FROM jobProfiles ORDER BY CName";

    // Insert
    public boolean insertJobProfile(JobProfile jp) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT_JOB_SQL)) {

            ps.setString(1, jp.getCName());
            ps.setString(2, jp.getJobTitle());
            ps.setString(3, jp.getExperience());
            ps.setString(4, jp.getSalary());
            ps.setString(5, jp.getMinPercentage());
            ps.setString(6, jp.getYop());
            ps.setInt(7, jp.getNoOfVac());
            ps.setDate(8, jp.getLastDate());
            ps.setString(9, jp.getCriteria());
            ps.setString(10, jp.getDescription());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    // Update
    public boolean updateJobProfile(JobProfile jp) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(UPDATE_JOB_SQL)) {

            ps.setString(1, jp.getCName());
            ps.setString(2, jp.getJobTitle());
            ps.setString(3, jp.getExperience());
            ps.setString(4, jp.getSalary());
            ps.setString(5, jp.getMinPercentage());
            ps.setString(6, jp.getYop());
            ps.setInt(7, jp.getNoOfVac());
            ps.setDate(8, jp.getLastDate());
            ps.setString(9, jp.getCriteria());
            ps.setString(10, jp.getDescription());
            ps.setInt(11, jp.getId());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    // Delete
    public boolean deleteJobProfile(int id) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(DELETE_JOB_SQL)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    // Get by ID
    public JobProfile getJobProfileById(int id) {
        JobProfile jp = null;
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_BY_ID_SQL)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                jp = extractJobProfile(rs);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return jp;
    }

    // Get by company
    public List<JobProfile> getJobProfilesByCompany(String cname) {
        List<JobProfile> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_BY_COMPANY_SQL)) {

            ps.setString(1, cname);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(extractJobProfile(rs));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    // Get all jobs
    public List<JobProfile> listAllJobs() {
        List<JobProfile> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_ALL_SQL);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(extractJobProfile(rs));
            }

        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    // Helper method
    private JobProfile extractJobProfile(ResultSet rs) throws SQLException {
        JobProfile jp = new JobProfile();
        jp.setId(rs.getInt("id"));
        jp.setCName(rs.getString("CName"));
        jp.setJobTitle(rs.getString("jobTitle"));
        jp.setExperience(rs.getString("experience"));
        jp.setSalary(rs.getString("salary"));
        jp.setMinPercentage(rs.getString("minPercentage"));
        jp.setYop(rs.getString("yop"));
        jp.setNoOfVac(rs.getInt("NoOfVac"));
        jp.setLastDate(rs.getDate("LastDate"));
        jp.setCriteria(rs.getString("criteria"));
        jp.setDescription(rs.getString("description"));
        return jp;
    }
}
