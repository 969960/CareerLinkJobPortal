<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>.sidebar {
    width: 220px;
    height: 90vh;
    background: #34495E;
    color: white;
    position: fixed;
    top: 70px;
    left: 0;
    padding-top: 20px;
    padding-left: 20px;
    padding-right: 20px;
}

.sidebar h2 {
    margin-bottom: 30px;
    color:white;
}

.sidebar a {
    text-decoration: none;
    color: white;
    display: block;
    padding: 12px 0;
    font-size: 16px;
}

.sidebar a:hover {
    background: #1ABC9C;
    padding-left: 10px;
    transition: 0.3s;
}	
</style>
</head>
<body>
<!-- AdminSidebar.jsp -->
<div class="sidebar">
    <h2>Admin Panel</h2>
    <a href="AdminDashboard.jsp">Dashboard</a>
    <a href="ManageCandidates.jsp">Manage Candidates</a>
	<a href="listCompany">View Companies</a>
	<a href="ManageJobs.jsp">Manage Jobs</a>
	<a   href="Company_Change_Password.jsp"style="color:red">Change Password</a>
	<a href="Company_Log-out.jsp" style="color:red" class="logout-btn" onclick="return confirm('Are you sure you want to logout?');">
    Logout
	</a>
	
</div>

</body>
</html>