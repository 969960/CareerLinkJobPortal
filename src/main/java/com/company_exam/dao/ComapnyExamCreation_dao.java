package com.company_exam.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.company_exam.model.Exam;
import com.employee.dao.DBConnection;

public class ComapnyExamCreation_dao {

	
    private static final String INSERT_EXAM = "INSERT INTO Exam (JobID, Post, ExamID, ExamName, Cutoff) VALUES (?, ?, ?, ?, ?)";
    private static final String DELETE_EXAM = "DELETE FROM Exam WHERE Post=?";
    private static final String UPDATE_EXAM = "UPDATE Exam SET JobID=?, ExamID=?, ExamName=?, Cutoff=? WHERE Post=?";
    private static final String GET_EXAM_BY_POST = "SELECT * FROM Exam WHERE Post=?";
    private static final String GET_EXAMS_BY_COMPANY = "SELECT * FROM Exam WHERE JobID=?"; 
    
    public boolean insertExam(Exam e) {
    	System.out.println("Exam Section ");

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT_EXAM)) {
            ps.setString(1, e.getJobID());
            ps.setString(2, e.getPost());
            ps.setString(3, e.getExamID());
            ps.setString(4, e.getExamName());
            ps.setString(5, e.getCutoff());
            return ps.executeUpdate() > 0;
        } catch (SQLException ex) {
            ex.printStackTrace();
            return false;
        }
    }

    public boolean updateExam(Exam e) {
    	System.out.println("Exam Section ");
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(UPDATE_EXAM)) {
            ps.setString(1, e.getJobID());
            ps.setString(2, e.getExamID());
            ps.setString(3, e.getExamName());
            ps.setString(4, e.getCutoff());
            ps.setString(5, e.getPost());
            return ps.executeUpdate() > 0;
        } catch (SQLException ex) {
            ex.printStackTrace();
            return false;
        }
    }

    public boolean deleteExam(String post) {
    	System.out.println("Exam Section ");

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(DELETE_EXAM)) {
            ps.setString(1, post);
            return ps.executeUpdate() > 0;
        } catch (SQLException ex) {
            ex.printStackTrace();
            return false;
        }
    }

    public Exam getExamByPost(String post) {
    	System.out.println("Exam Section ");

        Exam e = null;
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(GET_EXAM_BY_POST)) {
            ps.setString(1, post);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                e = new Exam();
                e.setJobID(rs.getString("JobID"));
                e.setPost(rs.getString("Post"));
                e.setExamID(rs.getString("ExamID"));
                e.setExamName(rs.getString("ExamName"));
                e.setCutoff(rs.getString("Cutoff"));
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return e;
    }

    public List<Exam> getExamsByCompany(String companyName) {
    	System.out.println("Exam Section ");

        List<Exam> list = new ArrayList<>();
        String sql = "SELECT * FROM exam WHERE JobID = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(GET_EXAMS_BY_COMPANY)) {

            ps.setString(1, companyName.trim());
            ResultSet rs = ps.executeQuery();

            if (!rs.isBeforeFirst()) {
            }

            while (rs.next()) {
                Exam e = new Exam();
                e.setJobID(rs.getString("JobID"));      
                e.setPost(rs.getString("Post"));
                e.setExamID(rs.getString("ExamID"));
                e.setExamName(rs.getString("ExamName"));
                e.setCutoff(rs.getString("Cutoff"));
                list.add(e);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public String getCompanyNameByUsername(String username1) {
        String companyName1 = "";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT CName FROM Com WHERE CUsername=?")) { // correct column name
             
            ps.setString(1, username1.trim());
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                companyName1 = rs.getString("CName").trim();
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return companyName1;
    }

}
