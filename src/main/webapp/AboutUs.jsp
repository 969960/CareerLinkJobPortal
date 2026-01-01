<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>About Us - CareerLink</title>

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
    max-width: 1000px;
    margin: 40px auto;
    padding: 20px;
    background-color: white;
    box-shadow: 0 0 15px rgba(0,0,0,0.1);
    border-radius: 8px;
    font-family: Arial, Helvetica, sans-serif;
}

h2, h3 {
    color: #0b4f8a;
    margin-top: 30px;
}

p, li {
    line-height: 1.8;
}

ul {
    list-style-type: disc;
    margin-left: 20px;
}

/* Team Section */
.team {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-around;
    margin-top: 30px;
}

.member {
    width: 220px;
    text-align: center;
    margin-bottom: 30px;
}

.member img {
    width: 180px;
    height: 180px;
    border-radius: 50%;
    object-fit: cover;
    border: 3px solid #0b4f8a;
}

/* Timeline / History */
.timeline {
    position: relative;
    margin: 40px 0;
}

.timeline::before {
    content: '';
    position: absolute;
    left: 50%;
    top: 0;
    width: 4px;
    height: 100%;
    background: #0b4f8a;
    transform: translateX(-50%);
}

.timeline-event {
    position: relative;
    width: 45%;
    padding: 20px;
    background: #f4f4f4;
    border-radius: 8px;
    margin-bottom: 30px;
}

.timeline-event.left {
    left: 0;
}

.timeline-event.right {
    left: 55%;
}

.timeline-event::before {
    content: '';
    position: absolute;
    top: 20px;
    width: 20px;
    height: 20px;
    background: #0b4f8a;
    border-radius: 50%;
}

.timeline-event.left::before {
    right: -10px;
}

.timeline-event.right::before {
    left: -10px;
}

/* FAQ Section */
.faq {
    margin-top: 30px;
}

.faq h3 {
    margin-bottom: 10px;
}

.faq-item {
    margin-bottom: 15px;
}

.faq-item p {
    margin-left: 20px;
}

/* Responsive */
@media (max-width: 768px) {
    .timeline-event, .timeline-event.left, .timeline-event.right {
        width: 100%;
        left: 0 !important;
    }

    .timeline::before {
        left: 20px;
    }
}
</style>

</head>
<body>

<!-- ===== Navbar ===== -->
<jsp:include page="Header.jsp"/>



<!-- ===== About Us Content ===== -->
<div class="container">
    <h2>Welcome to CareerLink</h2>
    <p>CareerLink is India’s premier job portal connecting job seekers and employers efficiently. Since 2015, we have helped thousands of professionals find their dream jobs and assisted companies in hiring top talent.</p>

    <h2>Our Mission</h2>
    <p>To provide a seamless, user-friendly platform that empowers individuals to advance their careers and enables companies to hire the right talent.</p>

    <h2>Our Vision</h2>
    <p>To become the most trusted and innovative career platform in India, bridging the gap between talent and opportunity.</p>

    <h2>Our Values</h2>
    <ul>
        <li><strong>Integrity:</strong> Honest and transparent practices.</li>
        <li><strong>Innovation:</strong> Always improving our platform and services.</li>
        <li><strong>Excellence:</strong> High-quality service to both employers and job seekers.</li>
        <li><strong>Community:</strong> Supporting a professional network and collaboration.</li>
    </ul>

    <h2>Company History</h2>
    <div class="timeline">
        <div class="timeline-event left">
            <h3>2015</h3>
            <p>Founded CareerLink to help professionals find meaningful work and companies hire effectively.</p>
        </div>
        <div class="timeline-event right">
            <h3>2018</h3>
            <p>Expanded services to include resume building and career guidance for job seekers.</p>
        </div>
        <div class="timeline-event left">
            <h3>2021</h3>
            <p>Launched mobile apps for Android and iOS for on-the-go job updates.</p>
        </div>
        <div class="timeline-event right">
            <h3>2025</h3>
            <p>Serving over 1 million users and partnering with top companies nationwide.</p>
        </div>
    </div>

    <h2>Our Team</h2>
    <div class="team">
        <div class="member">
            <img src="images/founder.jpg" alt="Founder">
            <h3>Jane Doe</h3>
            <p>Founder & CEO</p>
        </div>
        <div class="member">
            <img src="images/cto.jpg" alt="CTO">
            <h3>John Smith</h3>
            <p>Chief Technology Officer</p>
        </div>
        <div class="member">
            <img src="images/hr.jpg" alt="HR Manager">
            <h3>Emily Johnson</h3>
            <p>HR Manager</p>
        </div>
        <div class="member">
            <img src="images/marketing.jpg" alt="Marketing Head">
            <h3>Michael Lee</h3>
            <p>Head of Marketing</p>
        </div>
    </div>

    <h2>Achievements</h2>
    <ul>
        <li>1 Million+ registered users</li>
        <li>10,000+ companies hiring</li>
        <li>Top rated career portal in India by TechReview 2024</li>
        <li>Multiple awards for innovation and excellence in HR tech</li>
    </ul>

    <h2>FAQs</h2>
    <div class="faq">
        <div class="faq-item">
            <h3>How do I register as a job seeker?</h3>
            <p>Click on "New Registration" on the top menu, fill your details, and create a profile.</p>
        </div>
        <div class="faq-item">
            <h3>How can companies post jobs?</h3>
            <p>Companies can register via the "New Registration" link and access the employer dashboard to post jobs.</p>
        </div>
        <div class="faq-item">
            <h3>Is there a mobile app?</h3>
            <p>Yes, our mobile app is available for Android and iOS. Download from the App Store or Google Play.</p>
        </div>
    </div>

    <h2>Contact Us</h2>
    <p>Email: <a href="mailto:support@careerlink.com">support@careerlink.com</a><br>
       Phone: +91-9876543210<br>
       Address: 123, Tech Park, Mumbai, Maharashtra, India
    </p>
</div>

<!-- ===== Footer ===== -->
   <jsp:include page="footer.jsp"/>

</body>
</html>
