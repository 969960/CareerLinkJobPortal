<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<style>
/* Footer Container */
.admin-footer {
    background: #34495E;
    color: #fff;
    padding: 10px 20px;
    font-family: Arial, sans-serif;
}

.admin-footer .top-section {
    display: flex;
    justify-content: space-between;    /*logo and  */
        align-items: flex-start;
    flex-wrap: wrap;
}

/* Logo */
.admin-footer .logo img {

    height: 50px;
    width: auto;
}
.logo{
postion:relative;
padding-left:450px;
}

/* Right section: Quick Links + Social Icons */
.admin-footer .right-section {
    text-align: right;
    postion:relative;
    margin-top:15px;
    margin-right: 370px;
}

/* Quick Links */
.admin-footer .quicklinks a {
    color: #fff;
    text-decoration: none;
    margin: 0 5px;
    font-size: 12px;
    
}

/* Social Icons below Quick Links */
.admin-footer .social-icons {
    margin-top: 5px;
    margin-right: 45px;
    gap:15px;
    
}

.admin-footer .social-icons a {
    color: #fff;
    margin: 0 4px;
    font-size: 12px;
    text-decoration: none;
}

/* Copyright always centered at bottom */
.admin-footer .copyright {
    font-size: 10px;
    color: #ccc;
    text-align: center;
    margin-top: 10px;
    margin-left:100px;
}
</style>

<footer class="admin-footer">

    <!-- Top Section -->
    <div class="top-section">
        <!-- Logo -->
        <div class="logo">
            <img src="comapnylogo-WHITE.png" alt="CareerLink Logo">
        </div>

        <!-- Right Section: Quick Links + Social Icons -->
        <div class="right-section">
            <div class="quicklinks">
                <a href="AboutUs.jsp">About Us</a> |
                <a href="#">Contact</a> |
                <a href="#">Privacy</a>
            </div>
            <div class="social-icons">
                <a href="#"><i class="fab fa-facebook-f"></i></a>
                <a href="#"><i class="fab fa-twitter"></i></a>
                <a href="#"><i class="fab fa-linkedin-in"></i></a>
                <a href="#"><i class="fab fa-instagram"></i></a>
            </div>
        </div>
    </div>

    <!-- Bottom Section: Copyright -->
    <div class="copyright">
        © 2025 CareerLink. All rights reserved.
    </div>

</footer>

<!-- Font Awesome for social icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
