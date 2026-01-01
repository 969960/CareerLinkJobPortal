<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Contact Us - CareerLink</title>

<!-- Font Awesome for social icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

<style>

body {
    font-family: Arial, Helvetica, sans-serif;
    margin: 0;
    padding: 0;
    background: linear-gradient(135deg, #dbeafe, #bfdbfe);
}

.container {
    max-width: 900px;
    margin: 40px auto;
    padding: 20px;
    background-color: white;
    box-shadow: 0 0 15px rgba(0,0,0,0.1);
    border-radius: 8px;
    font-family: Arial, Helvetica, sans-serif;
}

h2 {
    color: #0b4f8a;
    margin-bottom: 20px;
    text-align:center;
}

/* Contact Form */
.contact-form {
    display: flex;
    flex-direction: column;
    gap: 15px;
}

.contact-form label {
    font-weight: bold;
}

.contact-form input, 
.contact-form textarea {
    padding: 10px;
    border: 1px solid #ccc;
    border-radius: 6px;
    width: 100%;
    box-sizing: border-box;
}

.contact-form button {
    background: #0b4f8a;
    color: white;
    padding: 12px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    font-size: 16px;
    transition: 0.3s;
}

.contact-form button:hover {
    background: #0066cc;
}

/* Contact Info */
.contact-info {
    margin-top: 30px;
    display: flex;
    flex-wrap: wrap;
    gap: 20px;
    justify-content: space-between;
}

.info-box {
    flex: 1 1 250px;
    background: #f4f4f4;
    padding: 20px;
    border-radius: 8px;
}

.info-box h4 {
    margin-bottom: 10px;
    color: #0b4f8a;
}

/* Map */
.map {
    margin-top: 30px;
    width: 100%;
    height: 300px;
    background: #ccc;
    display:flex;
    align-items:center;
    justify-content:center;
    color:#333;
    font-size:20px;
    border-radius: 8px;
}

@media (max-width:768px){
    .contact-info {
        flex-direction: column;
    }
}
</style>

</head>
<body>

   <jsp:include page="Header.jsp"/>


<script>
function toggleMenu() {
    const menu = document.getElementById('nav-menu');
    menu.classList.toggle('show');
}
</script>

<!-- ===== Contact Content ===== -->
<div class="container">
    <h2>Contact Us</h2>

    <!-- Contact Form -->
    <form class="contact-form" action="#" method="post">
        <label for="name">Your Name</label>
        <input type="text" id="name" name="name" placeholder="Enter your full name" required>

        <label for="email">Email Address</label>
        <input type="email" id="email" name="email" placeholder="Enter your email" required>

        <label for="subject">Subject</label>
        <input type="text" id="subject" name="subject" placeholder="Subject of your message" required>

        <label for="message">Message</label>
        <textarea id="message" name="message" rows="6" placeholder="Write your message here..." required></textarea>

        <button type="submit">Send Message</button>
    </form>

    <!-- Contact Info -->
    <div class="contact-info">
        <div class="info-box">
            <h4>Email</h4>
            <p>support@careerlink.com</p>
        </div>
        <div class="info-box">
            <h4>Phone</h4>
            <p>+91-9876543210</p>
        </div>
        <div class="info-box">
            <h4>Address</h4>
            <p>123, Tech Park, Mumbai, Maharashtra, India</p>
        </div>
    </div>

    <!-- Map Placeholder -->
    <div class="map">
        Google Map Placeholder
    </div>
</div>

<!-- ===== Footer ===== -->
   <jsp:include page="footer.jsp"/>

</body>
</html>
