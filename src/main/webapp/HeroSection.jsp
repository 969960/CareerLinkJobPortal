<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CareerLink - Hero Section</title>

<!-- Font Awesome for button icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

<style>
/* Hero Section Styles */
.hero {
    width: 100%;
    height: 500px;
    background: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)), 
    url(index-heroEmage.jpg) no-repeat center center;
    background-size: cover;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    color: #fff;
    text-align: center;
    padding: 0 20px;
}

.hero h1 {
    font-size: 48px;
    font-weight: bold;
    margin-bottom: 20px;
    text-shadow: 2px 2px 5px rgba(0,0,0,0.5);
    animation: fadeInDown 1s ease forwards;
    opacity: 0;
}

.hero p {
    font-size: 20px;
    margin-bottom: 30px;
    text-shadow: 1px 1px 4px rgba(0,0,0,0.5);
    animation: fadeInUp 1s ease forwards;
    opacity: 0;
    animation-delay: 0.3s;
}

.hero .btn-group {
    display: flex;
    gap: 20px;
    flex-wrap: wrap;
    justify-content: center;
}

.hero .btn {
    padding: 15px 30px;
    font-size: 16px;
    font-weight: bold;
    border-radius: 25px;
    border: none;
    cursor: pointer;
    transition: all 0.3s ease;
    text-decoration: none;
    display: flex;
    align-items: center;
    gap: 8px;
}

.btn-primary {
    background-color: #1ABC9C;
    color: #fff;
}

.btn-primary:hover {
    background-color: #16a085;
    transform: scale(1.1);
}

.btn-secondary {
    background-color: #3498DB;
    color: #fff;
}

.btn-secondary:hover {
    background-color: #2980B9;
    transform: scale(1.1);
}

/* Animations */
@keyframes fadeInDown {
    from { transform: translateY(-50px); opacity: 0; }
    to { transform: translateY(0); opacity: 1; }
}

@keyframes fadeInUp {
    from { transform: translateY(50px); opacity: 0; }
    to { transform: translateY(0); opacity: 1; }
}

/* Responsive */
@media (max-width:768px) {
    .hero h1 { font-size: 36px; }
    .hero p { font-size: 16px; }
    .hero .btn { padding: 12px 25px; font-size: 14px; }
    .hero { height: 400px; }
}


.featured-categories {
    display: flex;
    justify-content: center;
    gap: 30px;
    flex-wrap: wrap;
    margin: 40px 20px;
}

.category-card {
    background: #1ABC9C;
    color: #fff;
    padding: 30px 20px;
    border-radius: 12px;
    text-align: center;
    width: 220px;
    box-shadow: 0 4px 8px rgba(0,0,0,0.2);
    transition: transform 0.3s, background 0.3s;
}

.category-card h3 {
    font-size: 20px;
    margin-bottom: 15px;
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 8px;
}

.category-card p {
    font-size: 16px;
    margin-bottom: 15px;
}

.category-card a {
    color: #fff;
    text-decoration: underline;
    font-weight: bold;
}

.category-card:hover {
    transform: translateY(-10px);
    background: #16a085;
}

/* Different background colors for each card */
.featured-categories .category-card:nth-child(2) { background: #3498DB; }
.featured-categories .category-card:nth-child(2):hover { background: #2980B9; }

.featured-categories .category-card:nth-child(3) { background: #9B59B6; }
.featured-categories .category-card:nth-child(3):hover { background: #8e44ad; }

/* Responsive */
@media (max-width:768px) {
    .category-card { width: 80%; margin-bottom: 20px; }
    .featured-categories { gap: 20px; }
}
</style>

</head>
<body>

<div class="hero">
    <h1>Find Your Dream Job</h1>
    <p>Connecting talented candidates with top companies across the globe</p>
    <div class="btn-group">
        <a href="Registration.jsp" class="btn btn-primary"><i class="fas fa-user"></i> Register as Candidate</a>
        <a href="Company_Registration.jsp" class="btn btn-secondary"><i class="fas fa-building"></i> Register as Company</a>
        <a href="Login.jsp" class="btn btn-primary"><i class="fas fa-briefcase"></i>   Log-in Now</a>
    </div>
</div>
<!-- Featured Job Categories Section -->
<div class="featured-categories">
    <div class="category-card">
        <h3><i class="fas fa-laptop-code"></i> IT Jobs</h3>
        <p>120+ Openings</p>
        <a href="Employee_Home_Page.jsp?category=IT">Explore</a>
    </div>
    <div class="category-card">
        <h3><i class="fas fa-chart-line"></i> Finance Jobs</h3>
        <p>80+ Openings</p>
        <a href="Employee_Home_Page.jsp?category=Finance">Explore</a>
    </div>
    <div class="category-card">
        <h3><i class="fas fa-bullhorn"></i> Marketing Jobs</h3>
        <p>60+ Openings</p>
        <a href="Employee_Home_Page.jsp?category=Marketing">Explore</a>
    </div>
</div>



<!-- Font Awesome for icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">



</body>
</html>
