<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="com.employee.model.user"%>
<%@ page import="com.company.dao.CompanyDAO" %>
<%@ page import="com.company.model.C_User" %>
<%@ page import="java.util.List" %>
<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); // HTTP 1.0
response.setDateHeader("Expires", 0); // Proxies
%>

<%
    if(session == null || session.getAttribute("username") == null){
        response.sendRedirect("Login.jsp");
        return;
    }

    String username = (String) session.getAttribute("username");
    com.employee.dao.registrationDAO dao = new com.employee.dao.registrationDAO();
    user u = dao.getUserByUsername(username);

    if(u == null){
        response.sendRedirect("Login.jsp");
        return;
    }
%>
<%
    CompanyDAO companyDAO = new CompanyDAO();
    List<C_User> companyList = companyDAO.listAllCompanies();
%>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Home Page</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
    body {
        background-color: #f4f7f8;
        display: flex;
        min-height: 100vh;
        flex-direction: column;
    }
    main {
        flex: 1;
        padding-bottom:40px;
    }
    .welcome-card {
        background: linear-gradient(135deg, #007bff, #00c6ff);
        color: white;
        border-radius: 15px;
        padding: 30px;
        margin-bottom: 30px;
        box-shadow: 0 10px 20px rgba(0,0,0,0.1);
        text-align: center;
    }
    .welcome-card h2 {
        margin-bottom: 10px;
    }
    .quick-links .card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 20px rgba(0,0,0,0.15);
        transition: all 0.3s ease-in-out;
    }
    .quick-links .card {
        border-radius: 10px;
        transition: all 0.3s ease-in-out;
        cursor: pointer;
    }
    .quick-links .card-body i {
        font-size: 2rem;
        margin-bottom: 10px;
        color: #007bff;
    }




</style>
</head>
<body>

<main>
<!-- Navbar -->
<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
  <div class="container-fluid">
    <!-- Logo + Brand Name -->
    <a class="navbar-brand d-flex align-items-center" href="#">
        <img src="comapnylogo-WHITE.png" alt="CareerLink Logo" 
             style="height:40px; width:auto; margin-right:10px; border-radius:5px;">
    </a>

    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item"><a class="nav-link active" href="#">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="Registration_EditProfile.jsp">Edit Profile</a></li>
        <li class="nav-item"><a class="nav-link" href="Company_Change_Password.jsp">Change Password</a></li>
        <li class="nav-item"><a class="nav-link text-danger" href="Company_Log-out.jsp">Logout</a></li>
      </ul>
    </div>
  </div>
</nav>


<div class="container mt-4">

    <!-- Welcome Card -->
    <div class="welcome-card">
        <h2>Welcome, <%= u.getName() %>!</h2>
        <p>Email: <%= u.getEmail() %> | Mobile: <%= u.getPhone() %></p>
        <a href="Registration_EditProfile.jsp" class="btn btn-light btn-sm mt-2"><i class="fas fa-user-edit"></i> Edit Profile</a>
        <a href="Company_Change_Password.jsp" class="btn btn-light btn-sm mt-2"><i class="fas fa-key"></i> Change Password</a>
    </div>

    <!-- Quick Links Section -->
   <h4 class="mb-3">Apply Now</h4>
<div class="row row-cols-1 row-cols-md-3 g-4 quick-links">
    <% for(C_User company : companyList) { %>
        <div class="col">
            <div class="card text-center h-100" 
                 onclick="location.href='View_CompanyProfilesFOr_Employers.jsp?companyId=<%= company.getUsername() %>'">
                 
                <div class="card-body">
                    <i class="fas fa-building"></i>
                    <h5 class="card-title mt-2"><%= company.getName() %></h5>
                    <p class="card-text">View profiles for this company.</p>
                </div>
            </div>
        </div>
    <% } %>
</div>

        
</div>
</main>
<footer>
<jsp:include page="SmallFooter.jsp" />

</footer>




<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
