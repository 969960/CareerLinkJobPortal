<%@ page import="java.util.List" %>
<%@ page import="com.company_exam.model.Exam" %>
<%@ page import="java.sql.*"%>
<%@ page import="com.employee.dao.DBConnection"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String username = (String) session.getAttribute("username");
 
    if (session == null || session.getAttribute("username") == null) {
        response.sendRedirect("Login.jsp");
        return;
    }

    String companyName = (String) session.getAttribute("CName");
    if (companyName == null) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT CName FROM Com WHERE CUsername=?")) {
            ps.setString(1, username);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                companyName = rs.getString("CName");
                session.setAttribute("CName", companyName);
            }
        } catch(Exception e) { e.printStackTrace(); }
    }

    List<Exam> exams = (List<Exam>) request.getAttribute("Exams");
    if (exams == null && companyName != null) {
        exams = new com.company_exam.dao.ComapnyExamCreation_dao().getExamsByCompany(companyName);
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Company Exam List</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f5f5f5;
        }
        .container {
            margin-top: 50px;
        }
        table th, table td {
            text-align: center;
            vertical-align: middle;
        }
    </style>
</head>
<body>

<div class="container">
    <h2 class="mb-4 text-center">Exams for Company: <span class="text-primary"><%= companyName %></span></h2>

    <% if (exams == null || exams.isEmpty()) { %>
        <div class="alert alert-warning text-center">
            No exams found. <a href="Company_ExamCreation.jsp" class="alert-link">Create Exam</a>
        </div>
    <% } else { %>
        <table class="table table-bordered table-striped table-hover">
            <thead class="table-dark">
                <tr>
                    <th>JobID</th>
                    <th>Post</th>
                    <th>ExamID</th>
                    <th>Exam Name</th>
                    <th>Cutoff</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <% for (Exam e : exams) { %>
                    <tr>
                        <td><%= e.getJobID() %></td>
                        <td><%= e.getPost() %></td>
                        <td><%= e.getExamID() %></td>
                        <td><%= e.getExamName() %></td>
                        <td><%= e.getCutoff() %></td>
                        <td>
                         <!--    <a href="editExam?post=<%= e.getPost() %>" class="btn btn-sm btn-primary">Edit</a> -->
						<a href="deleteExam?Post=<%= e.getPost() %>" class="btn btn-sm btn-danger" onclick="return confirm('Are you sure?');">Delete</a>
                        </td>
                    </tr>
                <% } %>
            </tbody>
        </table>
    <% } %>

    <div class="text-center mt-4">
        <a href="Company_ExamCreation.jsp" class="btn btn-success">Add New Exam</a>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
