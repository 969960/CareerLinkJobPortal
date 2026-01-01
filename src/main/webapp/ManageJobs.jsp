<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.util.*, com.jobprofile.model.JobProfile, com.jobprofile.dao.JobProfileDAO"%>

<%
if (session == null || session.getAttribute("username") == null) {
    response.sendRedirect("index.jsp?logout=1"); // redirect to login
    return;
}
%>

<%
    JobProfileDAO dao = new JobProfileDAO();
    List<JobProfile> profiles = dao.listAllJobs();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Jobs | Admin</title>
<style>
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap');

body {
    font-family: 'Poppins', sans-serif;
    background-color: #f8fafc;
    margin: 0;
    padding: 20px;
}

.main-content {
    max-width: 1200px;
    margin: 50px auto 30px auto;
    background: #fff;
    padding: 30px 40px;
    margin-left:230px;
    border-radius: 15px;
    box-shadow: 0 6px 18px rgba(0,0,0,0.1);
}

h1 {
    color: #0b4f8a;
    text-align: center;
    margin-bottom: 25px;
}

table {
    width: 100%;
    border-collapse: collapse;
    box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}

th, td {
    padding: 12px 10px;
    border: 1px solid #cbd5e1;
    text-align: center;
    font-size: 14px;
}

th {
    background-color: #0b4f8a;
    color: #fff;
}

tr:nth-child(even) {
    background-color: #f1f5f9;
}

tr:hover {
    background-color: #e2f0ff;
}

.btn-delete {
    padding: 6px 12px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    color: #fff;
    font-weight: 500;
    background-color: #dc2626;
    transition: 0.3s;
}

.btn-delete:hover {
    background-color: #991b1b;
}
</style>
</head>
<body>
<jsp:include page="AdminHeader.jsp" />
<jsp:include page="AdminSidebar.jsp" />

<div class="main-content">
<h1>📄 All Job Profiles</h1>
<table>
<thead>
<tr>
<th>Company</th>
<th>Job Title</th>
<th>Experience</th>
<th>Salary</th>
<th>Min %</th>
<th>YOP</th>
<th>Vacancies</th>
<th>Last Date</th>
<th>Criteria</th>
<th>Description</th>
<th>Action</th>
</tr>
</thead>
<tbody>
<%
if(profiles != null && !profiles.isEmpty()) {
    for(JobProfile jp : profiles) {
%>
<tr>
<td><%= jp.getCName() %></td>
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
<form action="Delete_JobProfile" method="post" onsubmit="return confirm('Are you sure you want to delete this job?');">
<input type="hidden" name="jobId" value="<%= jp.getId() %>">
<button class="btn-delete">Delete</button>
</form>
</td>
</tr>
<% } } else { %>
<tr>
<td colspan="11" style="color:red; text-align:center;">No jobs found</td>
</tr>
<% } %>
</tbody>
</table>
</div>

<jsp:include page="SmallFooter.jsp" />
</body>
</html>
