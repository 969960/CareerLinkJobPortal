<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<!-- FontAwesome Icons -->
<link rel="stylesheet" 
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>

.sidebar {
    width: 240px;
    height: 100vh;
    background: #0b4f8a;
    color: #fff;
    padding: 20px 0;
    position: sticky;
    top: 0;
    left: 0;
    box-shadow: 2px 0 10px rgba(0,0,0,0.2);
    font-family: 'Poppins', sans-serif;
}

.sidebar h2 {
    text-align: center;
    margin-bottom: 30px;
    font-size: 22px;
    font-weight: 600;
    color: #ffffff;
}

.sidebar ul {
    list-style: none;
    padding: 0;
}

.sidebar ul li {
    padding: 12px 20px;
    font-size: 16px;
    transition: 0.3s;
}

.sidebar ul li a {
    text-decoration: none;
    color: #e2e8f0;
    display: flex;
    align-items: center;
    gap: 12px;
}

.sidebar ul li:hover {
    background: #0a4480;
    cursor: pointer;
}

.sidebar ul li i {
    font-size: 18px;
}

/* Divider Line */
.divider {
    width: 80%;
    margin: 15px auto;
    border-bottom: 1px solid #ffffff3b;
}

</style>

</head>
<body>

<div class="sidebar">

    <h2>CareerLink</h2>

    <ul>
        <li><a href="index.jsp"><i class="fa-solid fa-house"></i> Home</a></li>
        <li><a href="Login.jsp"><i class="fa-solid fa-user"></i> Login</a></li>
        <li><a href="Registration.jsp"><i class="fa-solid fa-user-plus"></i> Employee Register</a></li>
        <li><a href="Company_Registration.jsp"><i class="fa-solid fa-building"></i> Company Register</a></li>
    </ul>

    <div class="divider"></div>

    <h2 style="font-size:18px;">Resources</h2>

    <ul>
        <li><a href="#"><i class="fa-solid fa-briefcase"></i> Jobs</a></li>
        <li><a href="#"><i class="fa-solid fa-file-lines"></i> Resume Tips</a></li>
        <li><a href="#"><i class="fa-solid fa-lightbulb"></i> Interview Guide</a></li>
        <li><a href="AboutUs.jsp"><i class="fa-solid fa-circle-info"></i> About</a></li>
        <li><a href="ContactUs.jsp"><i class="fa-solid fa-phone"></i> Contact</a></li>
    </ul>

</div>

</body>
</html>
