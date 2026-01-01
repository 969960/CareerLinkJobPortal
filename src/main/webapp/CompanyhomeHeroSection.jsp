<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
.hero-section {
    width: 100%;
    height: 500px; /* fixed hero height */
background: url('Companyhome.jpeg') center/cover no-repeat;    border-radius: 8px;
    background-attachment: fixed; /* makes background fixed, non-scrollable */
    border-radius: 8px;
    position: relative;
    color: white;
    padding: 20px;
    box-shadow: 0 6px 12px rgba(0,0,0,0.25);
    scrollbar-width: none;       
}
hero-section::-webkit-scrollbar {       
    display: none;
}
/* Dark overlay for readability and matching theme */
.hero-section::before {
    content: "";
    position: absolute;
    inset: 0;
    background: rgba(11, 79, 138, 0.55); /* blue overlay to match theme */
    border-radius: 8px;
    z-index: 1;
}

/* Hero content scrollable only if it overflows, otherwise normal */
.hero-content {
    position: relative;
    z-index: 2;
}

.hero-content h1 {
    font-size: 36px;
    margin-bottom: 15px;
}

.hero-content p {
    font-size: 16px;
    line-height: 1.6;
    margin-bottom: 15px;
}

.hero-buttons {
    display: flex;
    gap: 10px;
    margin-top: 15px;
}

.hero-buttons a {
    padding: 10px 20px;
    border-radius: 30px;
    text-decoration: none;
    font-weight: 600;
    font-size: 14px;
    transition: 0.3s;
}

.hero-buttons .primary {
    background: #ffffff;
    color: #0b4f8a;
}

.hero-buttons .primary:hover {
    background: #e0e0e0;
    transform: scale(1.05);
}

.hero-buttons .outline {
    border: 2px solid #ffffff;
    color: #ffffff;
}

.hero-buttons .outline:hover {
    background: rgba(255,255,255,0.2);
    transform: scale(1.05);
}</style>
</head>
<body>

<div class="hero-section">
    <div class="hero-content">
        <h1>Welcome to CareerLink Hiring Portal</h1>
        <p>
            Manage job profiles, create exams, track applicants, and streamline your hiring workflow 
            with our smart dashboard. Everything you need to make recruitment fast, simple, and professional.
        </p>
        <p>
            Post jobs, view applications, and evaluate candidates online. Keep track of all hiring stages 
            in one centralized portal.
        </p>

        <div class="hero-buttons">
            <a href="Company_Add_JobProfile.jsp" target="_self" class="primary">Add Job Profile</a>
            <a href="Company_view_jobProfiles.jsp" target="_self" class="outline">View Profiles</a>
        </div>

        <p>
            Scroll through the portal for more features and insights. Stay productive and enhance the candidate experience.
        </p>
    </div>
</div>
</body>
</html>