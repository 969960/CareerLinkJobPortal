<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CareerLink Footer with App Badges (Original Structure)</title>

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

<style>
/* Reset basic styles */
body {
margin: 0;
padding: 0;
font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
background-color: #1a1a1a;
box-sizing:border-box;
}

/* Footer main container */
footer {
background-color: #fff;
color: #000;
font-size: 14px;
}

/* Top “Back to top” section */
.footer-top {
    background: #0b4f8a;
text-align: center;
padding: 12px 0;
}

.footer-top a {
color: white;
}

.footer-top a:hover {
text-decoration: underline;
}

/* Footer content layout */
.footer-content {
display: flex;
flex-wrap: wrap;
justify-content: space-between;
align-items: flex-start;
padding: 30px 10%;
gap: 20px;
}

/* Footer column */
.footer-column {
flex: 1 1 150px;
margin: 10px 0;
}

.footer-column h3 {
font-size: 16px;
margin-bottom: 10px;
}
.footer-column h4 {
    margin: 15px 0px 0px 0px; 
}

.footer-column a {
display: block;
color: #000;
text-decoration: none;
margin: 5px 0;
}

.footer-column a:hover {
color: #4fc3f7;
}

/* Logo & Social Icons */
.footer-column img {
height: 70px;
width: auto;
margin:0px;

}
.img-mainlogo{
height:150px;
}
.img-mainlogo {
    height: 80-100px; 
    margin-bottom: 5px; 
}

.social-icons a {
display: inline-block;
color: #000;
font-size: 20px;
margin: 0 4px;
transition: color 0.3s;
}

.social-icons a:hover {
color: #4fc3f7;
}

/* App badges */
.footer-app h3 {
margin-bottom: 5px;
}

.footer-app p {
font-size: 13px;
margin-bottom: 10px;
}

.app-badges {
display: flex;
gap: 10px;
justify-content: flex-start;
}

.app-badges img {
height: 40px;
width: auto;
transition: opacity 0.3s;
}

.app-badges img:hover {
opacity: 0.8;
}

/* Divider */
.footer-divider {
width: 90%;
height: 1px;
background-color: #ccc;
margin: 0 auto;
}

/* Bottom section */
.footer-bottom {
text-align: center;
padding: 15px 10px;
background-color: #f5f5f5;
}

.footer-bottom p {
margin: 5px 0;
font-size: 13px;
color: #555;
}

.footer-bottom a {
color: #4fc3f7;
text-decoration: none;
}

.footer-bottom a:hover {
text-decoration: underline;
}

/* Responsive */
@media (max-width: 768px) {
.footer-content {
flex-direction: column;
align-items: center;
}

```
.footer-column {
    flex: 1 1 100%;
    text-align: center;
}

.app-badges {
    justify-content: center;
}
```

}

</style>
</head>


<body>

<footer>
    <div class="footer-top">
        <a href="#">Back to top</a>
    </div>

<div class="footer-content">
    <!-- Logo & Social Section -->
    <div class="footer-column" >
        <div class="img-mainlogo"><img src="logo-blue.png" alt="CareerLink Logo">
       
         <div class="social-icons"style="text-align:center;">
            <h4>Connect with Us</h4>
            <a href="#"><i class="fab fa-linkedin"></i></a>
            <a href="#"><i class="fab fa-instagram"></i></a>
            <a href="#"><i class="fab fa-twitter"></i></a>
            <a href="#"><i class="fab fa-facebook"></i></a>
            <a href="#"><i class="fab fa-youtube"></i></a>
        </div>
        </div>
       
    </div>

    <!-- About / CareerLink Column -->
    <div class="footer-column">
        <h3>CareerLink</h3>
        <a href="#">About Us</a>
        <a href="#">Blog</a>
        <a href="#">Press</a>
        <a href="#">Contact</a>
    </div>

    <!-- Job Seekers Column -->
    <div class="footer-column">
        <h3>For Job Seekers</h3>
        <a href="#">Create Resume</a>
        <a href="#">Find Jobs</a>
        <a href="#">Career Advice</a>
        <a href="#">Help Centre</a>
    </div>

    <!-- Employers Column -->
    <div class="footer-column">
        <h3>For Employers</h3>
        <a href="#">Post a Job</a>
        <a href="#">Search Resumes</a>
        <a href="#">Recruiter Login</a>
    </div>

    <!-- App Download Column -->
    <div class="footer-column footer-app">
        <h3>Apply on the go</h3>
        <p>Get real-time job updates on the app</p>
        <div class="app-badges">
            <a href="#"><img src="appleplay.png" alt="App Store"></a>
            <a href="#"><img src="googleplay.png" alt="Google Play"></a>
        </div>
    </div>
</div>

<div class="footer-divider"></div>

<div class="footer-bottom">
    <p>
        <a href="#">Terms of Use</a> | 
        <a href="#">Privacy Policy</a> | 
        <a href="#">Cookies</a>
    </p>
    <p>© 2025 CareerLink.com — All rights reserved.</p>
</div>


</footer>

</body>
</html>

