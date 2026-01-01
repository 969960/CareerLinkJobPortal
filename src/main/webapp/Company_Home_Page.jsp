<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpSession"%>
<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); // HTTP 1.0
response.setDateHeader("Expires", 0); // Proxies
%>

<%
    if (session == null || session.getAttribute("username") == null) {
        response.sendRedirect("Login.jsp");
        return;
    }
    String username = (String) session.getAttribute("username");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Company Dashboard | CareerLink</title>

<style>
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap');

body {
    margin: 0;
    font-family: 'Poppins', sans-serif;
    background: #f3f4f6;
    display: flex;
    flex-direction: column;
    min-height: 100vh; /* allow growth when content is taller */
        scrollbar-width: none;     
}

body::-webkit-scrollbar {       
    display: none;
}



/* Header */
header {
    background: linear-gradient(90deg, #0b4f8a, #007bff);
    color: white;
    padding: 15px 30px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 4px 8px rgba(0,0,0,0.2);
    border-bottom-left-radius: 12px;
    border-bottom-right-radius: 12px;
}

header h1 {
    margin: 0;
    font-size: 24px;
    letter-spacing: 1px;
}
/* Logout Button on Header */
.logout-btn {
    background: #ef4444;
    color: white;
    text-decoration: none;
    padding: 8px 16px;
    border-radius: 30px;
    font-weight: 500;
    font-size: 14px;
    margin-left: 15px;
    position: relative;
    overflow: hidden;
    transition: all 0.3s ease;
    box-shadow: 0 4px 8px rgba(0,0,0,0.2);
}

/* Animated background effect */
.logout-btn::before {
    content: '';
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 100%;
    background: linear-gradient(90deg, #ef4444, #f87171, #ef4444);
    transition: all 0.4s ease;
}

.logout-btn:hover::before {
    left: 0;
}

.logout-btn:hover {
    transform: scale(1.05);
    box-shadow: 0 6px 12px rgba(239, 68, 68, 0.4);
}

/* Keep text above animated layer */
.logout-btn span,
.logout-btn {
    position: relative;
    z-index: 1;
}


header .user-info {
    font-size: 15px;
    font-weight: 500;
    display: flex;
    align-items: center;
    gap: 10px;
}

header .user-info span {
    background: rgba(255,255,255,0.2);
    padding: 6px 12px;
    border-radius: 8px;
}

/* Layout Wrapper */
.container {
    flex: 1;
    display: flex;
    overflow: visible; /* allow full scroll */
}


/* Sidebar */
.sidebar {
    width: 250px;
    background: #0b4f8a;
    color: white;
    display: flex;
    flex-direction: column;
    padding: 20px 10px;
    border-top-right-radius: 10px;
    border-bottom-right-radius: 10px;
    box-shadow: 3px 0 10px rgba(0,0,0,0.2);
    overflow-y: auto; /* ✅ Enables scrolling */
    scrollbar-width: thin; /* for Firefox */
    scrollbar-color: #3b82f6 #0b4f8a; /* custom scrollbar colors */
    position: sticky;
    top: 0;
    scrollbar-width: none; 
    
    height: calc(100vh - 70px); /* adjust based on header height */
}
.sidebar h2 {
    text-align: center;
    margin-bottom: 15px;
    font-size: 20px;
    color: #ffffff;
}

.sidebar h3 {
    margin: 15px 0 8px 15px;
    font-size: 15px;
    font-weight: 500;
    opacity: 0.9;
}

.sidebar a {
    color: white;
    text-decoration: none;
    padding: 10px 15px;
    margin: 3px 10px;
    border-radius: 6px;
    transition: all 0.3s;
    display: block;
    font-size: 14px;
}

.sidebar a:hover {
    background-color: #3b82f6;
    transform: translateX(5px);
}

.sidebar a.logout {
    margin-top: auto;
    background: #ef4444;
    text-align: center;
    font-weight: 500;
    letter-spacing: 0.5px;
}

.sidebar a.logout:hover {
    background: #dc2626;
}
.sidebar::-webkit-scrollbar {
    display: none;
}

.sidebar::-webkit-scrollbar-track {
    background: #0b4f8a;
    border-radius: 10px;
}

.sidebar::-webkit-scrollbar-thumb {
    background-color: #3b82f6;
    border-radius: 10px;
}

.sidebar::-webkit-scrollbar-thumb:hover {
    background-color: #2563eb;
}

/* Main content */
.main {
    flex: 1;
    background: #ffffff;
    border-radius: 12px;
    margin: 15px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.15);
    display: flex;
}

iframe {
    width: 100%;
    height: calc(100vh - 120px); /* adjust to fit your layout */
    border: none;
    border-radius: 12px;
    scrollbar-width: none;       /* Firefox */
    
}
iframe::-webkit-scrollbar {         
    display: none;
}

/* Footer */
footer {
    background: linear-gradient(90deg, #0b4f8a, #007bff);
    color: white;
    text-align: center;
    padding: 10px 0;
    font-size: 14px;
    letter-spacing: 0.5px;
    box-shadow: 0 -4px 8px rgba(0,0,0,0.2);
}
.main{
    scrollbar-width: none;       

}
.main::-webkit-scrollbar {       
    display: none;
}

</style>
</head>

<body>
<script>
    window.onload = function() {
        document.getElementById("mainFrame").src = "CompanyhomeHeroSection.jsp";
    }
</script>

<!-- Header -->
<!-- Header -->
<header>
    <div style="display:flex; align-items:center; gap:12px;">
        <img src="comapnylogo-WHITE.png" alt="CareerLink Logo" style="height:50px; width:auto;">
    </div>
    <div class="user-info">
        <span>Welcome - <b><%= username %></b></span>
		<a href="Company_Log-out.jsp" class="logout-btn" onclick="return confirm('Are you sure you want to logout?');">
   		 Logout
			</a>
    </div>
</header>


<!-- Sidebar + Main Area -->
<div class="container">
    <!-- Sidebar -->
    <div class="sidebar">
        <h2>Navigation</h2>
        
        <a href="company_home.jsp" target="mainFrame">Home</a>
        <h3>👤 Profile</h3>
        <a href="Company_edit_profile.jsp" target="mainFrame">Edit Profile</a>
        <a href="Company_Change_Password.jsp" target="mainFrame">Change Password</a>
        <h3>💼 Job Details</h3>
        <a href="Company_Add_JobProfile.jsp" target="mainFrame">Add Job Profiles</a>
        <a href="Company_view_jobProfiles.jsp" target="mainFrame">View Profiles</a>
        <h3>Exam</h3>
        <a href="Company_ExamCreation.jsp" target="mainFrame">Exam Creation</a>
        <a href="Company_examview.jsp" target="mainFrame">Exam View</a>
        <a href="add_question.jsp" target="mainFrame">Add Question</a>
        <a href="view_question.jsp" target="mainFrame">View Question</a>
        <a href="result.jsp" target="mainFrame">Result</a>
		<a href="Company_Log-out.jsp" class="logout" onclick="return confirm('Are you sure you want to logout?');">
 		   Logout
</a>
    </div>
		<div class="main">
    	<iframe name="mainFrame" id="mainFrame">
    	
    	</iframe>
		</div>
		
    <!-- Main content -->
   
</div>


<!-- Footer -->
<footer>
    © 2025 CareerLink. All rights reserved. | Designed with 💙 for smart hiring.
</footer>

</body>
</html>
