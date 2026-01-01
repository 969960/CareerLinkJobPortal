<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.util.*, java.sql.*, com.jobprofile.model.JobProfile, com.jobprofile.dao.JobProfileDAO"%>
<%@ page import="com.employee.dao.DBConnection"%>

<%
    String username = (String) session.getAttribute("username");
    if(username == null) { response.sendRedirect("Login.jsp"); return; }

    JobProfileDAO dao = new JobProfileDAO();
    String cname = ""; 
    try {
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement("SELECT CName FROM Com WHERE CUsername=?");
        ps.setString(1, username);
        ResultSet rs = ps.executeQuery();
        if(rs.next()) { cname = rs.getString("CName"); }
    } catch(Exception e){ e.printStackTrace(); }

    List<JobProfile> profiles = dao.getJobProfilesByCompany(cname);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Job Profiles | CareerLink</title>
<style>
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap');

body {
    font-family: 'Poppins', sans-serif;
    background-color: #f8fafc;
    margin: 0;
    padding: 20px;
}

.container {
    max-width: 1200px;
    margin: auto;
    background: #fff;
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 6px 18px rgba(0,0,0,0.1);
}

h2 {
    text-align: center;
    color: #0b4f8a;
    font-size: 28px;
    margin-bottom: 25px;
}

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
    font-size: 14px;
}

table th, table td {
    border: 1px solid #cbd5e1;
    padding: 12px 10px;
    text-align: center;
}

table th {
    background-color: #0b4f8a;
    color: #fff;
}

table tr:nth-child(even) {
    background-color: #f1f5f9;
}

table tr:hover {
    background-color: #e0f2fe;
}

.edit-btn, .delete-btn {
    padding: 6px 12px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    font-weight: 500;
    transition: 0.3s;
}

.edit-btn {
    background-color: #007bff;
    color: white;
}

.edit-btn:hover {
    background-color: #0056b3;
}

.delete-btn {
    background-color: #dc2626;
    color: white;
}

.delete-btn:hover {
    background-color: #991b1b;
}

</style>
</head>
<body>
<div class="container">
<h2>📄 <%= cname %> Your Job Profiles</h2>

<table>
<thead>
<tr>
<th>Job Title</th>
<th>Experience</th>
<th>Salary</th>
<th>Min %</th>
<th>YOP</th>
<th>Vacancies</th>
<th>Last Date</th>
<th>Criteria</th>
<th>Description</th>
<th>Actions</th>
</tr>
</thead>
<tbody>
<%
    if(profiles != null && !profiles.isEmpty()){
        for(JobProfile jp : profiles){
%>
<tr>
<td><%= jp.getJobTitle() %></td>
<td><%= jp.getExperience() %></td>
<td><%= jp.getSalary() %></td>
<td><%= jp.getMinPercentage() %></td>
<td><%= jp.getYop() %></td>
<td><%= jp.getNoOfVac() %></td>
<td><%= jp.getLastDate() %></td>
<td><%= jp.getCriteria() %></td>
<td><%= jp.getDescription() %></td>
<td>
<form action="Edit_Jobprofile" method="get" style="display:inline;">
<input type="hidden" name="jobId" value="<%= jp.getId() %>">
<button class="edit-btn">Edit</button>
</form>
<form action="Delete_JobProfile" method="post" style="display:inline;" onsubmit="return confirm('Delete this job profile?');">
<input type="hidden" name="jobId" value="<%= jp.getId() %>">
<button class="delete-btn">Delete</button>
</form>
</td>
</tr>
<%
        }
    } else {
%>
<tr><td colspan="10" style="color:red; text-align:center;">No job profiles found.</td></tr>
<% } %>
</tbody>
</table>
</div>
</body>
</html>
