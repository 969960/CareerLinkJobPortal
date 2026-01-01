<style>
/* Main content container */
.body{
margin:0px;
padding:0px;
box-sizing:border-box;
}
.content {
    background: rgba(255, 255, 255, 0.9);
    border-radius: 12px;
    padding: 25px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    text-align: center;
}

/* Hero image */
.content img.hero {
    max-width: 100%;
    height: auto;
    border-radius: 10px;
    margin-bottom: 20px;
}

/* Headings */
.content h1 {
    font-size: 28px;
    color: #0b4f8a;
    margin-bottom: 12px;
}

.content h2 {
    font-size: 22px;
    color: #0066cc;
    margin-bottom: 20px;
}

/* Paragraphs */
.content p {
    font-size: 16px;
    line-height: 1.6;
    color: #333;
    margin-bottom: 20px;
}

/* Call-to-action button */
.content .btn {
    display: inline-block;
    padding: 12px 25px;
    background: linear-gradient(90deg, #0b4f8a, #0066cc);
    color: #fff;
    text-decoration: none;
    border-radius: 8px;
    font-weight: bold;
    transition: all 0.3s ease;
}

.content .btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 4px 10px rgba(0,0,0,0.2);
}

/* Featured jobs grid */
.jobs-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 20px;
    margin-top: 30px;
}

.job-card {
    background: #f0f8ff;
    border-radius: 10px;
    padding: 15px;
    text-align: left;
    box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    transition: transform 0.3s, box-shadow 0.3s;
}

.job-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 6px 15px rgba(0,0,0,0.15);
}

.job-card h3 {
    margin-bottom: 8px;
    color: #0b4f8a;
}

.job-card p {
    margin-bottom: 10px;
    color: #333;
    font-size: 14px;
}

.job-card a {
    color: #0066cc;
    text-decoration: none;
    font-weight: bold;
}

.job-card a:hover {
    text-decoration: underline;
}
</style>

<div class="content">
    <img src="cityy.jpg" alt="Career Opportunities" class="hero">
    <h1>Welcome to CareerLink</h1>
    <h2>Your Gateway to the Best Jobs</h2>
    <p>Explore thousands of job opportunities, connect with top employers, and advance your career. Our portal provides real-time updates on jobs in IT, government, private sectors, and more.</p>
    <a href="#" class="btn">Get Started</a>

```
<div class="jobs-grid">
    <div class="job-card">
        <h3>Software Developer</h3>
        <p>Location: Mumbai | Full-time</p>
        <a href="#">Apply Now</a>
    </div>
    <div class="job-card">
        <h3>Data Analyst</h3>
        <p>Location: Pune | Part-time</p>
        <a href="#">Apply Now</a>
    </div>
    <div class="job-card">
        <h3>Project Manager</h3>
        <p>Location: Bangalore | Full-time</p>
        <a href="#">Apply Now</a>
    </div>
    <div class="job-card">
        <h3>HR Executive</h3>
        <p>Location: Delhi | Contract</p>
        <a href="#">Apply Now</a>
    </div>
</div>
```

</div>
