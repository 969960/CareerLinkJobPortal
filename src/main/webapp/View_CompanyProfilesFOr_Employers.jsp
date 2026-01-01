<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.jobprofile.model.JobProfile" %>
<%@ page import="com.jobprofile.dao.JobProfileDAO" %>
<%@ page import="com.employee.model.user" %>
<%@ page import="com.employee.dao.registrationDAO" %>
<%@ page import="com.company.dao.CompanyDAO" %>
<%@ page import="com.company.model.C_User" %>

<%
    // SESSION CHECK
    String userUsername = (String) session.getAttribute("username");
    if(userUsername == null){
        response.sendRedirect("Login.jsp");
        return;
    }

    registrationDAO userDao = new registrationDAO();
    user u = userDao.getUserByUsername(userUsername);
    if(u == null){
        response.sendRedirect("Login.jsp");
        return;
    }

    String companyId = request.getParameter("companyId");
    if(companyId == null || companyId.isEmpty()){
        out.println("<h3 style='color:red;'>Invalid Company!</h3>");
        return;
    }

    CompanyDAO compDao = new CompanyDAO();
    C_User company = compDao.getCompanyByUsername(companyId);
    String companyName = (company != null) ? company.getName() : "Unknown Company";

    JobProfileDAO jobDao = new JobProfileDAO();
    List<JobProfile> profiles = jobDao.getJobProfilesByCompany(companyName);
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Job Profiles | CareerLink</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
body {
    font-family: 'Poppins', sans-serif;
    margin: 0;
    background-color: #f4f7f8;
}
.sidebar {
    background-color: #0b4f8a; 
    color: white; 
    width: 220px; 
    height: 100vh; 
    position: fixed; 
    top: 0; 
    left: 0; 
    padding: 20px;
}
.sidebar h4 {
    margin-bottom: 25px;
    font-weight: 600;
}
.sidebar a {
    color: white;
    display: block;
    padding: 12px;
    text-decoration: none;
    border-radius: 5px;
    margin-bottom: 8px;
    font-weight: 500;
}
.sidebar a:hover {
    background-color: #063b6b;
}
.main-content {
    margin-left: 240px;
    padding: 20px;
}
.header {
    background-color: #0b4f8a;
    color: white;
    padding: 20px;
    border-radius: 10px;
    margin-bottom: 25px;
}
.job-card {
    border-radius: 10px;
    box-shadow: 0 6px 15px rgba(0,0,0,0.1);
    transition: 0.3s;
    background-color: #fff;
}
.job-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 20px rgba(0,0,0,0.15);
}
.apply-btn {
    background-color: #28a745;
    color: white;
    border: none;
    padding: 8px 16px;
    border-radius: 5px;
    cursor: pointer;
    transition: 0.3s;
}
.apply-btn:hover {
    background-color: #218838;
}


/* Responsive adjustments */
@media (max-width: 768px) {
    .sidebar {
        position: relative;
        width: 100%;
        height: auto;
    }
    .main-content {
        margin-left: 0;
    }
}
/* Sidebar */
.sidebar {
    position: fixed;
    top: 0;
    left: 0;
    width: 220px;
    height: 100vh;
    background-color: #0b4f8a;
    color: white;
    padding: 20px;
    overflow-y: auto;
    z-index: 1000;
}

/* Wrapper for content + footer */
.main-wrapper {
    margin-left: 0px; /* leave space for sidebar */
    display: flex;
    flex-direction: column;
    min-height: 100vh;
}

/* Main content */
.main-content {
    flex: 1; /* fills vertical space */
    padding: 20px;
}

/* Footer */
footer {
    background-color: #0b4f8a; /* same as sidebar */
    color: white;
    text-align: center;
    padding: 30px 20px;
}

/* Footer links */
footer a {
    color: #ffc107;
    text-decoration: none;
    margin: 0 5px;
}

footer a:hover {
    text-decoration: underline;
}

/* Responsive */
@media (max-width: 768px) {
    .sidebar {
        position: relative;
        width: 100%;
        height: auto;
    }
    .main-wrapper {
        margin-left: 0;
    }
    footer {
        text-align: center;
    }
}




</style>
</head>
<body>

<!-- Sidebar -->
 <div class="sidebar">
        <h4>CareerLink</h4>
        <a href="Employee_Home_Page.jsp"><i class="fas fa-home me-2"></i>Home</a>
        <a href="Registration_EditProfile.jsp"><i class="fas fa-user-edit me-2"></i>Edit Profile</a>
        <a href="EmployeeHome.jsp"><i class="fas fa-home me-2"></i>Back</a>
        
        <a href="Company_Log-out.jsp"><i class="fas fa-sign-out-alt me-2"></i>Logout</a>
    </div>

<!-- Main Content -->
<div class="main-wrapper">
        <div class="main-content">

    <div class="header">
        <h2 class="mb-2">Job Profiles for <%= companyName %></h2>
        <p class="mb-0">Welcome, <strong><%= u.getName() %></strong> | Email: <%= u.getEmail() %> | Phone: <%= u.getPhone() %></p>
    </div>

    <!-- Job Cards -->
    <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
        <%
            if(profiles != null && !profiles.isEmpty()){
                for(JobProfile jp : profiles){
        %>
        <div class="col">
            <div class="card job-card h-100 p-3">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title"><%= jp.getJobTitle() %></h5>
                    <p class="card-text mb-1"><strong>Experience:</strong> <%= jp.getExperience() %> years</p>
                    <p class="card-text mb-1"><strong>Salary:</strong> <%= jp.getSalary() %></p>
                    <p class="card-text mb-1"><strong>Min %:</strong> <%= jp.getMinPercentage() %> | <strong>YOP:</strong> <%= jp.getYop() %></p>
                    <p class="card-text mb-1"><strong>Vacancies:</strong> <%= jp.getNoOfVac() %></p>
                    <p class="card-text mb-1"><strong>Last Date:</strong> <%= jp.getLastDate() %></p>
                    <p class="card-text mb-1"><strong>Criteria:</strong> <%= jp.getCriteria() %></p>
                    <p class="card-text mb-3"><%= jp.getDescription() %></p>
                    <form action="ApplyJob" method="post" class="mt-auto">
                        <input type="hidden" name="jobId" value="<%= jp.getId() %>">
                        <button type="submit" class="apply-btn w-100">Apply Now</button>
                    </form>
                </div>
            </div>
        </div>
        <%
                }
            } else {
        %>
        <div class="col">
            <p class="text-danger">No job profiles found for this company.</p>
        </div>
        <%
            }
        %>
    </div>
</div>
  

 <!-- Footer -->
        <footer>
            <p class="mb-2">&copy; 2025 CareerLink. All rights reserved.</p>
            <a href="#">Privacy Policy</a> | <a href="#">Terms & Conditions</a>
        </footer>
    </div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
