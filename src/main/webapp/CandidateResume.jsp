<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="com.employee.dao.registrationDAO, com.employee.model.user" %>
<%
    String username = request.getParameter("username");
    user u = null;
    if(username != null) {
        registrationDAO dao = new registrationDAO();
        u = dao.getUserByUsername(username);
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Candidate Resume</title>
<link rel="stylesheet" href="css/admin.css">
<style>
    body {
        font-family: 'Poppins', sans-serif;
        background-color: #f4f7f9;
        margin: 0;
        padding: 0;
    }

    .main-content {
        margin-left: 240px; /* sidebar space */
        padding: 40px 30px;
    }

    .resume-container {
        max-width: 900px;
        margin: 0 auto;
        background: #fff;
        padding: 30px 40px;
        border-radius: 15px;
        margin-top: 100px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        transition: transform 0.3s, box-shadow 0.3s;
    }

    .resume-container:hover {
        transform: translateY(-5px);
        box-shadow: 0 15px 35px rgba(0,0,0,0.15);
    }

    h2 {
        color: #0b4f8a;
        margin-bottom: 25px;
        border-bottom: 2px solid #3498db;
        padding-bottom: 8px;
    }

    h3 {
        color: #0b4f8a;
        margin-bottom: 15px;
        font-size: 18px;
        position: relative;
    }

    h3::after {
        content: "";
        width: 50px;
        height: 3px;
        background-color: #3498db;
        position: absolute;
        left: 0;
        bottom: -5px;
        border-radius: 2px;
    }

    .section {
        margin-bottom: 25px;
    }

    .section p {
        margin: 8px 0;
        font-size: 14px;
        color: #444;
    }

    .section strong {
        width: 180px;
        display: inline-block;
        color: #333;
    }

    .experience-card {
        background: #eef6fb;
        padding: 20px;
        border-radius: 10px;
        margin-top: 10px;
        transition: background 0.3s, transform 0.3s;
    }

    .experience-card:hover {
        background: #d0e6f8;
        transform: translateY(-3px);
    }

    /* Add subtle divider lines */
    .section + .section {
        border-top: 1px solid #ddd;
        padding-top: 20px;
    }

    /* Responsive tweaks */
    @media (max-width: 768px) {
        .main-content {
            margin-left: 20px;
            padding: 20px;
        }

        .resume-container {
            padding: 20px;
        }

        .section strong {
            width: 140px;
        }
    }
</style>
</head>
<body>

<jsp:include page="AdminHeader.jsp" />
<jsp:include page="AdminSidebar.jsp" />

<div class="main-content">
    <div class="resume-container">
        <h2>Resume: <%= (u != null ? u.getName() : "Not Found") %></h2>

        <div class="section">
            <h3>Personal Information</h3>
            <p><strong>Username:</strong> <%= u.getUsername() %></p>
            <p><strong>Email:</strong> <%= u.getEmail() %></p>
            <p><strong>Phone:</strong> <%= u.getPhone() %></p>
            <p><strong>Gender:</strong> <%= u.getGender() %></p>
            <p><strong>Date of Birth:</strong> <%= u.getDob() %></p>
            <p><strong>Address:</strong> <%= u.getAddress() %>, <%= u.getState() %> - <%= u.getPincode() %></p>
            <p><strong>Category:</strong> <%= u.getCategory() %></p>
        </div>

        <div class="section">
            <h3>Education</h3>
            <p><strong>College:</strong> <%= u.getCollege() %></p>
            <p><strong>Branch:</strong> <%= u.getBranch() %></p>
            <p><strong>Degree:</strong> <%= u.getDegree() %></p>
            <p><strong>Marks:</strong> <%= u.getPercentDegree() %> %</p>
            <p><strong>College Email:</strong> <%= u.getCollegeEmail() %></p>
            <p><strong>College Phone:</strong> <%= u.getCollegePhone() %></p>
        </div>

        <% if("Experienced".equalsIgnoreCase(u.getCategory())) { %>
        <div class="section">
            <h3>Professional Experience</h3>
            <div class="experience-card">
                <p><strong>Company:</strong> <%= u.getCompany() %></p>
                <p><strong>Designation:</strong> <%= u.getDesignation() %></p>
                <p><strong>Years of Experience:</strong> <%= u.getExperience() %></p>
                <p><strong>Salary:</strong> ₹<%= u.getSalary() %></p>
                <p><strong>Company Address:</strong> <%= u.getCompanyAddress() %></p>
            </div>
        </div>
        <% } %>
    </div>
</div>

<jsp:include page="SmallFooter.jsp" />
</body>
</html>
